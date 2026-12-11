#[cfg(target_os = "android")]
core::arch::global_asm!(
    ".global _start",
    "_start:",
    "mov x0, sp",
    "mov x1, #0",
    "adrp x2, main",
    "add x2, x2, :lo12:main",
    "adrp x3, _umi_structors",
    "add x3, x3, :lo12:_umi_structors",
    "b __libc_init",
    ".section .rodata",
    ".balign 8",
    "_umi_structors:",
    ".quad 0, 0, 0, 0",
);
