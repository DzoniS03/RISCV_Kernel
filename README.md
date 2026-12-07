# RISC-V Kernel

A small multithreaded kernel for **RISC-V (RV64IMA)**, written in C++ and assembly, that runs on QEMU's `virt` machine. It supports synchronous context switching.

## Features

- **Memory allocator:** `MemoryAllocator` manages the kernel heap (`mem_alloc` / `mem_free`).
- **Threads:** a TCB per thread, a FIFO ready-queue `Scheduler`, and context switching in assembly (`contextSwitch.S`).
- **Traps and system calls:** a supervisor trap entry (`supervisorTrap.S`) and `trapHandler.cpp`, which dispatches `ecall`s and handles timer and console interrupts.
- **Semaphores:** `sem_open`, `sem_close`, `sem_wait`, `sem_signal`, plus `sem_wait_n` and `sem_signal_n`.
- **Console I/O:** `getc` and `putc`.
- **Extras:** `get_thread_id`, `thread_join`, and a cap on the number of threads running at once (`Thread::setMaximumThreads`).

## APIs

User code can use either of two interfaces.

**C API** ([h/syscall_c.h](h/syscall_c.h)):

| Code | Function |
|------|----------|
| 0x01 / 0x02 | `mem_alloc`, `mem_free` |
| 0x11 / 0x12 / 0x13 | `thread_create`, `thread_exit`, `thread_dispatch` |
| 0x21 – 0x26 | `sem_open`, `sem_close`, `sem_wait`, `sem_signal`, `sem_wait_n`, `sem_signal_n` |
| 0x41 / 0x42 | `getc`, `putc` |
| 0x50 / 0x51 | `get_thread_id`, `thread_join` |

**C++ API** ([h/syscall_cpp.hpp](h/syscall_cpp.hpp)): the `Thread`, `Semaphore` and `Console` classes, which wrap the C API.

## Project layout

```
h/        kernel headers (TCB, scheduler, semaphores, allocator, RISC-V helpers, syscall APIs)
src/      kernel sources (main, trap handling, context switch, syscalls, ...)
lib/      prebuilt course libraries (hw, console)
test/     course test suite (userMain picks which test to run)
kernel.ld linker script
Makefile  build and run targets
```

## Building and running

You need a RISC-V GCC toolchain (`riscv64-unknown-elf-` or `riscv64-linux-gnu-`) and `qemu-system-riscv64`.

```sh
make            # build the kernel image
make qemu       # build and run in QEMU (-nographic)
make qemu-gdb   # run in QEMU, waiting for a GDB connection
make clean
```

At startup, `main` sets the trap vector, initializes the allocator, enables interrupts, and runs `userMain` in its own thread. `userMain` asks for a test number:

| Test | What it checks |
|------|----------------|
| 1, 2 | Threads, C and C++ API (synchronous context switch) |
| 3, 4 | Producer/consumer with semaphores, C and C++ API |
| 5 | `time_sleep` (C API) *(not supported)* |
| 6 | Producer/consumer, C++ API, asynchronous context switch |
| 7 | User code runs in user mode (expected not to finish normally) |

To quit QEMU, press `Ctrl-A`, then `X`.

## License

The project base comes from xv6 (MIT). See [LICENSE](LICENSE).
