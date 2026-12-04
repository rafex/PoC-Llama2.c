# llama2.c project guidance

- This repository manages the upstream `karpathy/llama2.c` checkout in `build/llama2.c/`.
- Keep upstream source ignored and do not commit downloaded model checkpoints or generated binaries.
- `Makefile` owns compilation and installation. `justfile` exposes user-facing tasks and delegates to Make.
- Install versioned binaries under `/opt/llama2.c/versions/` and update `/opt/llama2.c/current` only after a successful build.
