#include <errno.h>
#include <fcntl.h>
#include <linux/videodev2.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

static uint64_t now_us(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (uint64_t)ts.tv_sec * 1000000ULL + ts.tv_nsec / 1000ULL;
}

static void dump_formats(int fd, uint32_t type, const char* label) {
    struct v4l2_fmtdesc d;
    memset(&d, 0, sizeof(d));
    d.type = type;
    printf("%s formats:\n", label);
    while (ioctl(fd, VIDIOC_ENUM_FMT, &d) == 0) {
        char fcc[5] = {
            (char)(d.pixelformat & 0xff),
            (char)((d.pixelformat >> 8) & 0xff),
            (char)((d.pixelformat >> 16) & 0xff),
            (char)((d.pixelformat >> 24) & 0xff),
            0
        };
        printf("  [%u] %s (%s) flags=0x%x\n", d.index, fcc, d.description, d.flags);
        d.index++;
    }
}

static int test_encode(const char* dev, uint32_t cap_fourcc, const char* name) {
    printf("\n=== TEST ENCODE %s (1920x1080 @ 60fps) ===\n", name);
    int fd = open(dev, O_RDWR);
    if (fd < 0) { perror("open"); return -1; }

    struct v4l2_capability cap;
    if (ioctl(fd, VIDIOC_QUERYCAP, &cap) == 0) {
        printf("driver=%s card=%s caps=0x%x\n", cap.driver, cap.card, cap.device_caps);
    }

    // 1. Set CAPTURE (encoded) format first
    struct v4l2_format cfmt;
    memset(&cfmt, 0, sizeof(cfmt));
    cfmt.type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
    cfmt.fmt.pix_mp.width = 1920;
    cfmt.fmt.pix_mp.height = 1080;
    cfmt.fmt.pix_mp.pixelformat = cap_fourcc;
    cfmt.fmt.pix_mp.num_planes = 1;
    cfmt.fmt.pix_mp.plane_fmt[0].sizeimage = 2 * 1024 * 1024;
    if (ioctl(fd, VIDIOC_S_FMT, &cfmt) < 0) {
        printf("S_FMT CAPTURE failed: %s\n", strerror(errno));
        close(fd); return -1;
    }
    printf("CAPTURE S_FMT ok: %ux%u sizeimage=%u\n",
           cfmt.fmt.pix_mp.width, cfmt.fmt.pix_mp.height, cfmt.fmt.pix_mp.plane_fmt[0].sizeimage);

    // 2. Set OUTPUT (raw NV12) format
    struct v4l2_format ofmt;
    memset(&ofmt, 0, sizeof(ofmt));
    ofmt.type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
    ofmt.fmt.pix_mp.width = 1920;
    ofmt.fmt.pix_mp.height = 1080;
    ofmt.fmt.pix_mp.pixelformat = V4L2_PIX_FMT_NV12;
    ofmt.fmt.pix_mp.num_planes = 1;
    if (ioctl(fd, VIDIOC_S_FMT, &ofmt) < 0) {
        printf("S_FMT OUTPUT failed: %s\n", strerror(errno));
        close(fd); return -1;
    }
    printf("OUTPUT S_FMT ok: %ux%u planes=%u stride=%u sizeimage=%u\n",
           ofmt.fmt.pix_mp.width, ofmt.fmt.pix_mp.height,
           ofmt.fmt.pix_mp.num_planes,
           ofmt.fmt.pix_mp.plane_fmt[0].bytesperline,
           ofmt.fmt.pix_mp.plane_fmt[0].sizeimage);

    // 3. Set framerate & bitrate & header mode
    struct v4l2_streamparm sp;
    memset(&sp, 0, sizeof(sp));
    sp.type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
    sp.parm.output.timeperframe.numerator = 1;
    sp.parm.output.timeperframe.denominator = 60;
    ioctl(fd, VIDIOC_S_PARM, &sp);

    struct v4l2_control ctrl;
    ctrl.id = V4L2_CID_MPEG_VIDEO_BITRATE; ctrl.value = 16000000;
    ioctl(fd, VIDIOC_S_CTRL, &ctrl);
    ctrl.id = V4L2_CID_MPEG_VIDEO_HEADER_MODE; ctrl.value = V4L2_MPEG_VIDEO_HEADER_MODE_JOINED_WITH_1ST_FRAME;
    ioctl(fd, VIDIOC_S_CTRL, &ctrl);

    // 4. REQBUFS + MMAP (4 out, 4 cap)
    struct v4l2_requestbuffers req;
    memset(&req, 0, sizeof(req));
    req.count = 4; req.type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE; req.memory = V4L2_MEMORY_MMAP;
    if (ioctl(fd, VIDIOC_REQBUFS, &req) < 0) { perror("REQBUFS OUT"); close(fd); return -1; }
    int n_out = req.count;

    memset(&req, 0, sizeof(req));
    req.count = 4; req.type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE; req.memory = V4L2_MEMORY_MMAP;
    if (ioctl(fd, VIDIOC_REQBUFS, &req) < 0) { perror("REQBUFS CAP"); close(fd); return -1; }
    int n_cap = req.count;

    void* out_map[4] = {0}; uint32_t out_len[4] = {0};
    void* cap_map[4] = {0}; uint32_t cap_len[4] = {0};

    for (int i = 0; i < n_out; i++) {
        struct v4l2_plane pl[1]; memset(pl, 0, sizeof(pl));
        struct v4l2_buffer b; memset(&b, 0, sizeof(b));
        b.type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE; b.memory = V4L2_MEMORY_MMAP;
        b.index = i; b.length = 1; b.m.planes = pl;
        if (ioctl(fd, VIDIOC_QUERYBUF, &b) < 0) { perror("QUERYBUF OUT"); close(fd); return -1; }
        out_len[i] = pl[0].length;
        out_map[i] = mmap(NULL, pl[0].length, PROT_READ|PROT_WRITE, MAP_SHARED, fd, pl[0].m.mem_offset);
        memset(out_map[i], 0x80, out_len[i]);
    }
    for (int i = 0; i < n_cap; i++) {
        struct v4l2_plane pl[1]; memset(pl, 0, sizeof(pl));
        struct v4l2_buffer b; memset(&b, 0, sizeof(b));
        b.type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE; b.memory = V4L2_MEMORY_MMAP;
        b.index = i; b.length = 1; b.m.planes = pl;
        if (ioctl(fd, VIDIOC_QUERYBUF, &b) < 0) { perror("QUERYBUF CAP"); close(fd); return -1; }
        cap_len[i] = pl[0].length;
        cap_map[i] = mmap(NULL, pl[0].length, PROT_READ|PROT_WRITE, MAP_SHARED, fd, pl[0].m.mem_offset);
        if (ioctl(fd, VIDIOC_QBUF, &b) < 0) { perror("QBUF CAP"); close(fd); return -1; }
    }

    uint32_t t_out = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
    uint32_t t_cap = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
    if (ioctl(fd, VIDIOC_STREAMON, &t_out) < 0) { perror("STREAMON OUT"); close(fd); return -1; }
    if (ioctl(fd, VIDIOC_STREAMON, &t_cap) < 0) { perror("STREAMON CAP"); close(fd); return -1; }

    // Encode 10 frames and time them
    uint64_t t0 = now_us();
    int encoded = 0;
    for (int f = 0; f < 10; f++) {
        int idx = f % n_out;
        if (f >= n_out) {
            struct v4l2_plane pl[1]; memset(pl, 0, sizeof(pl));
            struct v4l2_buffer b; memset(&b, 0, sizeof(b));
            b.type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE; b.memory = V4L2_MEMORY_MMAP;
            b.length = 1; b.m.planes = pl;
            ioctl(fd, VIDIOC_DQBUF, &b);
            idx = b.index;
        }
        // Simple gradient
        memset(out_map[idx], (uint8_t)(f * 20), 1920 * 1080);

        struct v4l2_plane pl[1]; memset(pl, 0, sizeof(pl));
        pl[0].bytesused = ofmt.fmt.pix_mp.plane_fmt[0].sizeimage;
        struct v4l2_buffer b; memset(&b, 0, sizeof(b));
        b.type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE; b.memory = V4L2_MEMORY_MMAP;
        b.index = idx; b.length = 1; b.m.planes = pl;
        b.timestamp.tv_sec = 0; b.timestamp.tv_usec = f * 16667;
        if (ioctl(fd, VIDIOC_QBUF, &b) < 0) { perror("QBUF OUT"); break; }

        struct v4l2_plane cpl[1]; memset(cpl, 0, sizeof(cpl));
        struct v4l2_buffer cb; memset(&cb, 0, sizeof(cb));
        cb.type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE; cb.memory = V4L2_MEMORY_MMAP;
        cb.length = 1; cb.m.planes = cpl;
        if (ioctl(fd, VIDIOC_DQBUF, &cb) == 0) {
            uint8_t* p = (uint8_t*)cap_map[cb.index];
            printf("  frame %d: bytes=%u flags=0x%x hdr=%02x %02x %02x %02x %02x\n",
                   f, cpl[0].bytesused, cb.flags, p[0], p[1], p[2], p[3], p[4]);
            encoded++;
            ioctl(fd, VIDIOC_QBUF, &cb);
        } else {
            perror("DQBUF CAP");
            break;
        }
    }
    uint64_t dt = now_us() - t0;
    printf("Encoded %d frames in %.2f ms (%.1f fps)\n", encoded, dt / 1000.0,
           encoded > 0 ? (encoded * 1000000.0 / dt) : 0.0);

    ioctl(fd, VIDIOC_STREAMOFF, &t_out);
    ioctl(fd, VIDIOC_STREAMOFF, &t_cap);
    for (int i = 0; i < n_out; i++) if (out_map[i]) munmap(out_map[i], out_len[i]);
    for (int i = 0; i < n_cap; i++) if (cap_map[i]) munmap(cap_map[i], cap_len[i]);
    close(fd);
    return 0;
}

int main(int argc, char** argv) {
    const char* dev = argc > 1 ? argv[1] : "/dev/video2";
    int fd = open(dev, O_RDWR);
    if (fd < 0) { perror("open"); return 1; }
    dump_formats(fd, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE, "OUTPUT (raw)");
    dump_formats(fd, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE, "CAPTURE (encoded)");
    close(fd);

    test_encode(dev, V4L2_PIX_FMT_H264, "H.264");
    test_encode(dev, V4L2_PIX_FMT_HEVC, "HEVC");
    return 0;
}
