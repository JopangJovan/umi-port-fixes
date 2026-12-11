use std::ffi::{c_char, c_int, c_void, CString};
use std::fs;
use std::path::{Path, PathBuf};
use std::ptr;
use std::sync::mpsc::{self, Sender};
use std::thread;

use crate::camera::BgrFrame;
use crate::{log_e, log_i, log_w};

pub const FEATURE_DIM: usize = 256;
pub const MATCH_THRESHOLD: f32 = 0.44;
pub const LIVENESS_THRESHOLD: f32 = 0.50;
pub const EYE_OPEN_THRESHOLD: f32 = 0.50;
const MAX_ADAPT_FEATURES: usize = 8;

const ST_FMT_RGB888: c_int = 10;
const ST_ORIENT_UP: c_int = 1;

const RTLD_NOW: c_int = 2;
const RTLD_GLOBAL: c_int = 0x100;

use std::sync::atomic::{AtomicUsize, Ordering as AtomicOrdering};

static GPU_DELEGATE_CALLS: AtomicUsize = AtomicUsize::new(0);
static REAL_GPU_CREATE: std::sync::OnceLock<
    Option<unsafe extern "C" fn(*const TfLiteGpuDelegateOptionsV2) -> *mut c_void>,
> = std::sync::OnceLock::new();
static REAL_GPU_DELETE: std::sync::OnceLock<Option<unsafe extern "C" fn(*mut c_void)>> =
    std::sync::OnceLock::new();

#[repr(C)]
pub struct TfLiteGpuDelegateOptionsV2 {
    pub is_precision_loss_allowed: i32,
    pub inference_preference: i32,
    pub inference_priority1: i32,
    pub inference_priority2: i32,
    pub inference_priority3: i32,
    pub experimental_flags: i64,
    pub max_delegated_partitions: i32,
}

#[no_mangle]
pub extern "C" fn TfLiteGpuDelegateOptionsV2Default() -> TfLiteGpuDelegateOptionsV2 {
    TfLiteGpuDelegateOptionsV2 {
        is_precision_loss_allowed: 1,
        inference_preference: 0,
        inference_priority1: 2, // TFLITE_GPU_INFERENCE_PRIORITY_MIN_LATENCY
        inference_priority2: 0,
        inference_priority3: 0,
        experimental_flags: 0,
        max_delegated_partitions: 1,
    }
}

#[no_mangle]
pub extern "C" fn TfLiteGpuDelegateV2Create(options: *const TfLiteGpuDelegateOptionsV2) -> *mut c_void {
    let idx = GPU_DELEGATE_CALLS.fetch_add(1, AtomicOrdering::SeqCst);
    // Models 0..3 succeed on OpenGL/ANGLE GPU; model 4 (31 nodes) has an unsupported transpose op
    if idx >= 4 {
        return ptr::null_mut();
    }
    if let Some(Some(f)) = REAL_GPU_CREATE.get() {
        unsafe { f(options) }
    } else {
        ptr::null_mut()
    }
}

#[no_mangle]
pub extern "C" fn TfLiteGpuDelegateV2Delete(delegate: *mut c_void) {
    if delegate.is_null() {
        return;
    }
    if let Some(Some(f)) = REAL_GPU_DELETE.get() {
        unsafe { f(delegate) };
    }
}

extern "C" {
    fn dlopen(filename: *const c_char, flags: c_int) -> *mut c_void;
    fn dlsym(handle: *mut c_void, symbol: *const c_char) -> *mut c_void;
    fn dlerror() -> *const c_char;
}

#[repr(C)]
#[derive(Clone)]
pub struct StTeeFeature {
    pub data: [f32; FEATURE_DIM],
    pub len: c_int,
}

impl Default for StTeeFeature {
    fn default() -> Self {
        Self {
            data: [0.0; FEATURE_DIM],
            len: 0,
        }
    }
}

type FnCreateHandle = unsafe extern "C" fn(*mut *mut c_void, *mut c_void) -> c_int;
type FnInitialize = unsafe extern "C" fn(*mut c_void, *const c_char) -> c_int;
type FnUninitialize = unsafe extern "C" fn(*mut c_void) -> c_int;
type FnDestroyHandle = unsafe extern "C" fn(*mut c_void) -> c_int;
type FnSdkVersion = unsafe extern "C" fn() -> *const c_char;
type FnImageCreate = unsafe extern "C" fn(
    *mut c_void,
    *const u8,
    c_int,
    c_int,
    c_int,
    c_int,
    *mut *mut c_void,
    *mut c_void,
) -> c_int;
type FnImageRelease = unsafe extern "C" fn(*mut c_void, *mut c_void) -> c_int;
type FnDetect =
    unsafe extern "C" fn(*mut c_void, c_int, *mut c_void, *mut u8, *mut c_void) -> c_int;
type FnEyeState = unsafe extern "C" fn(
    *mut c_void,
    c_int,
    *mut c_void,
    *mut c_void,
    *mut u8,
    *mut [usize; 3],
    *mut [f32; 4],
) -> c_int;
type FnLiveness = unsafe extern "C" fn(
    *mut c_void,
    c_int,
    *mut c_void,
    *mut c_void,
    *mut u8,
    *mut f32,
) -> c_int;
type FnExtract = unsafe extern "C" fn(
    *mut c_void,
    c_int,
    *mut c_void,
    *mut c_void,
    *mut u8,
    *mut StTeeFeature,
    *mut *mut c_void,
    *mut *mut c_void,
) -> c_int;
type FnCompare = unsafe extern "C" fn(
    *mut c_void,
    c_int,
    *const StTeeFeature,
    *const StTeeFeature,
    *mut f32,
) -> c_int;
type FnTemplateRelease = unsafe extern "C" fn(*mut c_void, *mut c_void) -> c_int;
type FnUpgradeMidRelease = unsafe extern "C" fn(*mut c_void, *mut c_void) -> c_int;

struct StApi {
    _lib: *mut c_void,
    handle: *mut c_void,
    uninitialize: FnUninitialize,
    destroy_handle: FnDestroyHandle,
    image_create: FnImageCreate,
    image_release: FnImageRelease,
    detect: FnDetect,
    eyestate: FnEyeState,
    liveness: FnLiveness,
    extract: FnExtract,
    compare: FnCompare,
    template_release: FnTemplateRelease,
    upgrade_mid_release: FnUpgradeMidRelease,
}

impl Drop for StApi {
    fn drop(&mut self) {
        unsafe {
            if !self.handle.is_null() {
                (self.uninitialize)(self.handle);
                (self.destroy_handle)(self.handle);
                self.handle = ptr::null_mut();
            }
        }
    }
}

unsafe fn load_sym<T>(lib: *mut c_void, name: &str) -> Result<T, String> {
    let cname = CString::new(name).unwrap();
    let ptr = dlsym(lib, cname.as_ptr());
    if ptr.is_null() {
        return Err(format!("dlsym({}) failed", name));
    }
    Ok(std::mem::transmute_copy(&ptr))
}

unsafe fn dlerr_str() -> String {
    let e = dlerror();
    if e.is_null() {
        "unknown dlopen error".to_string()
    } else {
        std::ffi::CStr::from_ptr(e).to_string_lossy().into_owned()
    }
}

impl StApi {
    fn init(store_dir: &Path) -> Result<Self, String> {
        log_i!("Loading Xiaomi HyperOS 3 SenseTime GPU Face Engine...");
        unsafe {
            let lib_dir = "/data/adb/modules/umi_face_hal/lib64";
            for dep in [
                "libc++_shared.so",
                "libtensorflowlite.so",
                "libtensorflowlite_gpu_delegate.so",
            ] {
                let dep_path = CString::new(format!("{}/{}", lib_dir, dep)).unwrap();
                let h = dlopen(dep_path.as_ptr(), RTLD_NOW | RTLD_GLOBAL);
                if h.is_null() {
                    return Err(format!("dlopen {} failed: {}", dep, dlerr_str()));
                }
                if dep == "libtensorflowlite_gpu_delegate.so" {
                    let s_create = dlsym(h, b"TfLiteGpuDelegateV2Create\0".as_ptr() as *const c_char);
                    let s_delete = dlsym(h, b"TfLiteGpuDelegateV2Delete\0".as_ptr() as *const c_char);
                    let _ = REAL_GPU_CREATE.set(if s_create.is_null() { None } else { Some(std::mem::transmute(s_create)) });
                    let _ = REAL_GPU_DELETE.set(if s_delete.is_null() { None } else { Some(std::mem::transmute(s_delete)) });
                }
            }
            let lib_path =
                CString::new(format!("{}/libjni_stfaceunlock_api.so", lib_dir)).unwrap();
            let lib = dlopen(lib_path.as_ptr(), RTLD_NOW | RTLD_GLOBAL);
            if lib.is_null() {
                return Err(format!(
                    "dlopen libjni_stfaceunlock_api.so failed: {}",
                    dlerr_str()
                ));
            }
            let sdk_version: FnSdkVersion = load_sym(lib, "st_tee_sdk_version")?;
            let create_handle: FnCreateHandle = load_sym(lib, "st_tee_create_handle")?;
            let initialize: FnInitialize = load_sym(lib, "st_tee_initialize")?;
            let uninitialize: FnUninitialize = load_sym(lib, "st_tee_uninitialize")?;
            let destroy_handle: FnDestroyHandle = load_sym(lib, "st_tee_destroy_handle")?;
            let image_create: FnImageCreate = load_sym(lib, "st_tee_image_create")?;
            let image_release: FnImageRelease = load_sym(lib, "st_tee_image_release")?;
            let detect: FnDetect = load_sym(lib, "st_tee_detect")?;
            let eyestate: FnEyeState = load_sym(lib, "st_tee_eyestate")?;
            let liveness: FnLiveness = load_sym(lib, "st_tee_liveness")?;
            let extract: FnExtract = load_sym(lib, "st_tee_extract")?;
            let compare: FnCompare = load_sym(lib, "st_tee_compare")?;
            let template_release: FnTemplateRelease = load_sym(lib, "st_tee_template_release")?;
            let upgrade_mid_release: FnUpgradeMidRelease =
                load_sym(lib, "st_tee_upgrade_mid_release")?;

            let ver_ptr = sdk_version();
            if !ver_ptr.is_null() {
                let ver = std::ffi::CStr::from_ptr(ver_ptr).to_string_lossy();
                log_i!("SenseTime SDK version: {}", ver);
            }

            let mut handle: *mut c_void = ptr::null_mut();
            let rc = create_handle(&mut handle, ptr::null_mut());
            if rc != 0 || handle.is_null() {
                return Err(format!("st_tee_create_handle failed: rc={}", rc));
            }

            let cache_dir = CString::new(store_dir.to_string_lossy().as_ref()).unwrap();
            let t0 = std::time::Instant::now();
            let rc = initialize(handle, cache_dir.as_ptr());
            if rc != 0 {
                destroy_handle(handle);
                return Err(format!("st_tee_initialize failed: rc={}", rc));
            }
            log_i!(
                "SenseTime GPU engine initialized in {}ms",
                t0.elapsed().as_millis()
            );

            let api = StApi {
                _lib: lib,
                handle,
                uninitialize,
                destroy_handle,
                image_create,
                image_release,
                detect,
                eyestate,
                liveness,
                extract,
                compare,
                template_release,
                upgrade_mid_release,
            };

            // Warm up GPU pipelines once at startup so the very first lockscreen unlock is fast
            let t_warm = std::time::Instant::now();
            let dummy = BgrFrame {
                width: 240,
                height: 320,
                data: vec![128u8; 240 * 320 * 3],
            };
            let _ = api.run_enroll(&dummy);
            log_i!("SenseTime GPU warm-up done in {}ms", t_warm.elapsed().as_millis());

            Ok(api)
        }
    }

    fn run_enroll(&self, frame: &BgrFrame) -> Option<StTeeFeature> {
        unsafe {
            let mut img: *mut c_void = ptr::null_mut();
            let rc = (self.image_create)(
                self.handle,
                frame.data.as_ptr(),
                frame.width as c_int,
                frame.height as c_int,
                ST_FMT_RGB888,
                ST_ORIENT_UP,
                &mut img,
                ptr::null_mut(),
            );
            if rc != 0 || img.is_null() {
                log_w!("st_tee_image_create failed: rc={}", rc);
                return None;
            }

            let mut face_info = [0u8; 4096];
            let rc_det = (self.detect)(
                self.handle,
                0,
                img,
                face_info.as_mut_ptr(),
                ptr::null_mut(),
            );
            if rc_det != 0 {
                log_i!("st_tee_detect (enroll) rc={}", rc_det);
                (self.image_release)(self.handle, img);
                return None;
            }

            let mut feat = StTeeFeature::default();
            let mut tmpl: *mut c_void = ptr::null_mut();
            let mut mid: *mut c_void = ptr::null_mut();
            let rc_ext = (self.extract)(
                self.handle,
                0,
                img,
                ptr::null_mut(),
                face_info.as_mut_ptr(),
                &mut feat,
                &mut tmpl,
                &mut mid,
            );
            if !tmpl.is_null() {
                (self.template_release)(self.handle, tmpl);
            }
            if !mid.is_null() {
                (self.upgrade_mid_release)(self.handle, mid);
            }
            (self.image_release)(self.handle, img);

            if rc_ext != 0 || feat.len <= 0 {
                log_w!(
                    "st_tee_extract (enroll) failed: rc={} len={}",
                    rc_ext,
                    feat.len
                );
                return None;
            }
            Some(feat)
        }
    }

    fn run_auth(
        &self,
        frame: &BgrFrame,
        require_attention: bool,
        enrolled: &[(i32, Vec<StTeeFeature>)],
    ) -> AuthOutcome {
        unsafe {
            let mut img: *mut c_void = ptr::null_mut();
            let rc = (self.image_create)(
                self.handle,
                frame.data.as_ptr(),
                frame.width as c_int,
                frame.height as c_int,
                ST_FMT_RGB888,
                ST_ORIENT_UP,
                &mut img,
                ptr::null_mut(),
            );
            if rc != 0 || img.is_null() {
                return AuthOutcome::NoFace;
            }

            let mut face_info = [0u8; 4096];
            let rc_det = (self.detect)(
                self.handle,
                0,
                img,
                face_info.as_mut_ptr(),
                ptr::null_mut(),
            );
            if rc_det != 0 {
                (self.image_release)(self.handle, img);
                return AuthOutcome::NoFace;
            }

            let mut live_score: f32 = 0.0;
            let rc_live = (self.liveness)(
                self.handle,
                0,
                img,
                img,
                face_info.as_mut_ptr(),
                &mut live_score,
            );
            if rc_live != 0 || live_score < LIVENESS_THRESHOLD {
                log_w!(
                    "ST liveness rejected: rc={} score={:.3} (thresh={:.2})",
                    rc_live,
                    live_score,
                    LIVENESS_THRESHOLD
                );
                (self.image_release)(self.handle, img);
                return AuthOutcome::Spoof(live_score);
            }

            if require_attention {
                let occ_buf = [1i32; 16];
                let mut occ_vec = [
                    occ_buf.as_ptr() as usize,
                    occ_buf.as_ptr().add(occ_buf.len()) as usize,
                    occ_buf.as_ptr().add(occ_buf.len()) as usize,
                ];
                let mut eye_scores = [0.0f32; 4];
                let rc_eye = (self.eyestate)(
                    self.handle,
                    0,
                    img,
                    img,
                    face_info.as_mut_ptr(),
                    &mut occ_vec,
                    &mut eye_scores,
                );
                let e0 = eye_scores[0];
                let e2 = eye_scores[2];
                let eyes_open = rc_eye == 0
                    && ((e0 >= EYE_OPEN_THRESHOLD && e2 >= EYE_OPEN_THRESHOLD)
                        || (e0.max(e2) >= 0.95 && e0.min(e2) >= 0.14));
                log_i!(
                    "ST eyestate: [{:.3}, {:.3}, {:.3}, {:.3}] open={}",
                    eye_scores[0],
                    eye_scores[1],
                    eye_scores[2],
                    eye_scores[3],
                    eyes_open
                );
                if !eyes_open {
                    (self.image_release)(self.handle, img);
                    return AuthOutcome::EyesClosed(eye_scores);
                }
            }

            let mut probe = StTeeFeature::default();
            let mut tmpl: *mut c_void = ptr::null_mut();
            let mut mid: *mut c_void = ptr::null_mut();
            let rc_ext = (self.extract)(
                self.handle,
                0,
                img,
                ptr::null_mut(),
                face_info.as_mut_ptr(),
                &mut probe,
                &mut tmpl,
                &mut mid,
            );
            if !tmpl.is_null() {
                (self.template_release)(self.handle, tmpl);
            }
            if !mid.is_null() {
                (self.upgrade_mid_release)(self.handle, mid);
            }
            (self.image_release)(self.handle, img);

            if rc_ext != 0 || probe.len <= 0 {
                return AuthOutcome::NoFace;
            }

            let mut best: Option<(i32, f32)> = None;
            for (enrollment_id, feats) in enrolled {
                for enrolled_feat in feats {
                    let mut sim: f32 = 0.0;
                    let rc_cmp = (self.compare)(
                        self.handle,
                        0,
                        &probe,
                        enrolled_feat,
                        &mut sim,
                    );
                    if rc_cmp == 0 && best.map_or(true, |(_, s)| sim > s) {
                        best = Some((*enrollment_id, sim));
                    }
                }
            }

            if let Some((id, sim)) = best {
                log_i!(
                    "ST compare: id={} sim={:.3} live={:.3} (thresh={:.2})",
                    id,
                    sim,
                    live_score,
                    MATCH_THRESHOLD
                );
                if sim >= MATCH_THRESHOLD {
                    let adapt = if sim >= 0.52 && sim < 0.85 && live_score >= 0.90 {
                        Some(probe)
                    } else {
                        None
                    };
                    return AuthOutcome::Match(id, sim, adapt);
                }
                return AuthOutcome::Mismatch(sim);
            }
            AuthOutcome::Mismatch(0.0)
        }
    }
}

enum GpuJob {
    WarmUp,
    Enroll {
        frame: BgrFrame,
        reply: Sender<Option<StTeeFeature>>,
    },
    Auth {
        frame: BgrFrame,
        require_attention: bool,
        enrolled: Vec<(i32, Vec<StTeeFeature>)>,
        reply: Sender<AuthOutcome>,
    },
}

#[derive(Clone)]
pub struct EnrolledFace {
    pub user_id: i32,
    pub enrollment_id: i32,
    pub features: Vec<StTeeFeature>,
}

pub enum AuthOutcome {
    NoFace,
    Spoof(f32),
    EyesClosed([f32; 4]),
    Match(i32, f32, Option<StTeeFeature>),
    Mismatch(f32),
}

pub struct FaceRecognizer {
    gpu_tx: Sender<GpuJob>,
    pub enrolled: Vec<EnrolledFace>,
    pub require_attention: bool,
    pub require_diversity: bool,
    store_path: PathBuf,
    features_path: PathBuf,
}

impl FaceRecognizer {
    pub fn load(_model_dir: &Path, store_dir: &Path) -> Result<Self, String> {
        let _ = fs::create_dir_all(store_dir);

        // Run all SenseTime TFLite GPU/EGL calls on ONE dedicated thread so the EGL context
        // stays bound to the exact thread that initialized TfLiteGpuDelegateV2.
        let (job_tx, job_rx) = mpsc::channel::<GpuJob>();
        let (init_tx, init_rx) = mpsc::channel::<Result<(), String>>();
        let sdir = store_dir.to_path_buf();

        thread::Builder::new()
            .name("st-gpu".into())
            .spawn(move || {
                let api = match StApi::init(&sdir) {
                    Ok(a) => {
                        let _ = init_tx.send(Ok(()));
                        a
                    }
                    Err(e) => {
                        let _ = init_tx.send(Err(e));
                        return;
                    }
                };
                while let Ok(job) = job_rx.recv() {
                    match job {
                        GpuJob::WarmUp => {
                            let dummy = BgrFrame {
                                width: 240,
                                height: 320,
                                data: vec![128u8; 240 * 320 * 3],
                            };
                            let _ = api.run_enroll(&dummy);
                        }
                        GpuJob::Enroll { frame, reply } => {
                            let _ = reply.send(api.run_enroll(&frame));
                        }
                        GpuJob::Auth {
                            frame,
                            require_attention,
                            enrolled,
                            reply,
                        } => {
                            let _ = reply.send(api.run_auth(&frame, require_attention, &enrolled));
                        }
                    }
                }
            })
            .map_err(|e| format!("spawn st-gpu failed: {}", e))?;

        init_rx
            .recv()
            .map_err(|_| "st-gpu thread exited during init".to_string())??;

        let store_path = store_dir.join("st_templates.bin");
        let features_path = store_dir.join("features.bin");
        let mut rec = Self {
            gpu_tx: job_tx,
            enrolled: Vec::new(),
            require_attention: true,
            require_diversity: false,
            store_path,
            features_path,
        };
        rec.load_store();
        rec.load_features();
        log_i!(
            "FaceRecognizer ready ({} enrolled templates, require_attention={})",
            rec.enrolled.len(),
            rec.require_attention
        );
        Ok(rec)
    }

    /// Non-blocking GPU wake-up triggered in parallel with camera open to boost Adreno clocks.
    pub fn warmup_gpu(&self) {
        let _ = self.gpu_tx.send(GpuJob::WarmUp);
    }

    pub fn enroll_frame(&self, frame: BgrFrame) -> Option<StTeeFeature> {
        let (tx, rx) = mpsc::channel();
        if self.gpu_tx.send(GpuJob::Enroll { frame, reply: tx }).is_err() {
            return None;
        }
        rx.recv().ok().flatten()
    }

    pub fn auth_frame(&self, user_id: i32, frame: BgrFrame) -> AuthOutcome {
        let enrolled: Vec<(i32, Vec<StTeeFeature>)> = self
            .enrolled
            .iter()
            .filter(|f| f.user_id == user_id)
            .map(|f| (f.enrollment_id, f.features.clone()))
            .collect();
        let (tx, rx) = mpsc::channel();
        if self
            .gpu_tx
            .send(GpuJob::Auth {
                frame,
                require_attention: self.require_attention,
                enrolled,
                reply: tx,
            })
            .is_err()
        {
            return AuthOutcome::NoFace;
        }
        rx.recv().unwrap_or(AuthOutcome::NoFace)
    }

    pub fn adapt_enrollment(&mut self, user_id: i32, enrollment_id: i32, feat: StTeeFeature) {
        if let Some(face) = self
            .enrolled
            .iter_mut()
            .find(|f| f.user_id == user_id && f.enrollment_id == enrollment_id)
        {
            if face.features.len() < MAX_ADAPT_FEATURES {
                face.features.push(feat);
                log_i!(
                    "Adapted template id={} (now {} samples)",
                    enrollment_id,
                    face.features.len()
                );
                self.save_store();
            }
        }
    }

    pub fn add_enrollment(&mut self, user_id: i32, features: Vec<StTeeFeature>) -> i32 {
        let next_id = self
            .enrolled
            .iter()
            .filter(|f| f.user_id == user_id)
            .map(|f| f.enrollment_id)
            .max()
            .unwrap_or(0)
            + 1;
        self.enrolled.push(EnrolledFace {
            user_id,
            enrollment_id: next_id,
            features,
        });
        self.save_store();
        next_id
    }

    pub fn remove_enrollments(&mut self, user_id: i32, ids: &[i32]) -> Vec<i32> {
        let mut removed = Vec::new();
        self.enrolled.retain(|f| {
            if f.user_id == user_id && ids.contains(&f.enrollment_id) {
                removed.push(f.enrollment_id);
                false
            } else {
                true
            }
        });
        self.save_store();
        removed
    }

    pub fn list_enrollments(&self, user_id: i32) -> Vec<i32> {
        self.enrolled
            .iter()
            .filter(|f| f.user_id == user_id)
            .map(|f| f.enrollment_id)
            .collect()
    }

    pub fn set_require_attention(&mut self, enabled: bool) {
        self.require_attention = enabled;
        self.save_features();
    }

    fn save_features(&self) {
        let mut buf = [0u8; 2];
        buf[0] = self.require_attention as u8;
        buf[1] = self.require_diversity as u8;
        let _ = fs::write(&self.features_path, buf);
    }

    fn load_features(&mut self) {
        if let Ok(b) = fs::read(&self.features_path) {
            if b.len() >= 2 {
                self.require_attention = b[0] != 0;
                self.require_diversity = b[1] != 0;
            }
        }
    }

    fn save_store(&self) {
        let mut out = Vec::new();
        out.extend_from_slice(&(self.enrolled.len() as u32).to_le_bytes());
        for f in &self.enrolled {
            out.extend_from_slice(&f.user_id.to_le_bytes());
            out.extend_from_slice(&f.enrollment_id.to_le_bytes());
            out.extend_from_slice(&(f.features.len() as u32).to_le_bytes());
            for feat in &f.features {
                out.extend_from_slice(&feat.len.to_le_bytes());
                for &v in &feat.data {
                    out.extend_from_slice(&v.to_le_bytes());
                }
            }
        }
        if let Err(e) = fs::write(&self.store_path, &out) {
            log_e!("Failed to save templates: {}", e);
        }
    }

    fn load_store(&mut self) {
        let Ok(buf) = fs::read(&self.store_path) else {
            return;
        };
        if buf.len() < 4 {
            return;
        }
        let mut off = 0usize;
        let count = u32::from_le_bytes(buf[off..off + 4].try_into().unwrap()) as usize;
        off += 4;
        for _ in 0..count {
            if off + 12 > buf.len() {
                break;
            }
            let user_id = i32::from_le_bytes(buf[off..off + 4].try_into().unwrap());
            let enrollment_id = i32::from_le_bytes(buf[off + 4..off + 8].try_into().unwrap());
            let nfeat = u32::from_le_bytes(buf[off + 8..off + 12].try_into().unwrap()) as usize;
            off += 12;
            let mut features = Vec::with_capacity(nfeat);
            for _ in 0..nfeat {
                if off + 4 + FEATURE_DIM * 4 > buf.len() {
                    break;
                }
                let len = i32::from_le_bytes(buf[off..off + 4].try_into().unwrap());
                off += 4;
                let mut data = [0.0f32; FEATURE_DIM];
                for d in &mut data {
                    *d = f32::from_le_bytes(buf[off..off + 4].try_into().unwrap());
                    off += 4;
                }
                features.push(StTeeFeature { data, len });
            }
            self.enrolled.push(EnrolledFace {
                user_id,
                enrollment_id,
                features,
            });
        }
    }
}
