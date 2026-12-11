mod aidl_face;
mod binder_ffi;
mod camera;
mod crt;
mod log;
mod recognizer;

use std::path::Path;
use std::sync::Arc;

use aidl_face::{register_face_service, HalState};
use binder_ffi::{ABinderProcess_joinThreadPool, ABinderProcess_setThreadPoolMaxThreadCount, ABinderProcess_startThreadPool};
use recognizer::FaceRecognizer;

fn main() {
    log_i!("Starting Umi Rust Face Unlock HAL (AIDL V5)...");

    let model_dir = Path::new("/data/adb/modules/umi_face_hal/models");
    let store_dir = Path::new("/data/vendor/face");

    let rec = match FaceRecognizer::load(model_dir, store_dir) {
        Ok(r) => r,
        Err(e) => {
            log_e!("Failed to initialize FaceRecognizer: {}", e);
            std::process::exit(1);
        }
    };

    unsafe {
        ABinderProcess_setThreadPoolMaxThreadCount(4);
        ABinderProcess_startThreadPool();
    }

    let state = Arc::new(HalState::new(rec));
    if let Err(e) = register_face_service(state) {
        log_e!("Failed to register IFace/default: {}", e);
        std::process::exit(1);
    }

    log_i!("Umi Face HAL running and ready.");
    unsafe {
        ABinderProcess_joinThreadPool();
    }
}
