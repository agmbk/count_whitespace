# ASM

## Analysis

We can benefit from the assembly with even basic knowledge. In the `count_whitespaces_bytes` method, for
instance, we can observe the compiler's auto-vectorization:

- **Without AVX2:** The compiler is restricted to **128-bit XMM registers**.
- **With AVX2:** The compiler utilizes **256-bit YMM registers** with AVX specific instructions (VEX) starting with `v`.

By doubling the width of each register, the CPU processes twice as much data per instruction. This streamlines the
binary, as fewer operations and register swaps are required to handle the same amount of data.

## Note

`cargo asm` does not automatically pick up environment variables defined in `.cargo/config.toml`. To generate the
correct assembly, they must be explicitly defined in your current shell environment.
