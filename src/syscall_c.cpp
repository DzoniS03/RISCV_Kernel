//
// Created by os on 6/23/26.
//

#include "../h/syscall_c.h"

#include "../h/print.hpp"
#include "../lib/console.h"

static uint64 syscall(uint64 op_code, uint64 arg1 = 0, uint64 arg2 = 0, uint64 arg3 = 0) {
    // __asm__ volatile ("mv a3, %0" : : "r" (arg3));
    // __asm__ volatile ("mv a2, %0" : : "r" (arg2));
    // __asm__ volatile ("mv a1, %0" : : "r" (arg1));
    // __asm__ volatile ("mv a0, %0" : : "r" (op_code));
    //
    // __asm__ volatile ("ecall");
    //
    // uint64 ret;
    // __asm__ volatile ("mv %0, a0" : "=r" (ret));
    // return ret;

    register uint64 r0 asm("a0") = op_code;
    register uint64 r1 asm("a1") = arg1;
    register uint64 r2 asm("a2") = arg2;
    register uint64 r3 asm("a3") = arg3;
    asm volatile ("ecall" : "+r"(r0) : "r"(r1), "r"(r2), "r"(r3) : "memory");
    return r0;
}

// 0x01
void* mem_alloc(size_t size) {
    size_t num_of_blocks = (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    return (void*) syscall(MEM_ALLOC, num_of_blocks);
}

// 0x02
int mem_free(void* ptr) {
    if (ptr == nullptr) return -1;
    return (int) syscall(MEM_FREE, (uint64) ptr);
}

// 0x11
int thread_create(thread_t* handle, void(start_routine)(void*), void* arg) {
    if (handle == nullptr) return -1;
    return (int) syscall(THREAD_CREATE, (uint64) handle, (uint64) start_routine, (uint64) arg);
}

int thread_exit() {
    return (int) syscall(THREAD_EXIT);
}

// 0x13
void thread_dispatch() {
    syscall(THREAD_DISPATCH);
}

// 0x21
int sem_open(sem_t* handle, unsigned init) {
    return (int) syscall(SEM_OPEN, (uint64) handle, (uint64) init);
}

// 0x22
int sem_close(sem_t handle) {
    return (int) syscall(SEM_CLOSE, (uint64) handle);
}

// 0x23
int sem_wait(sem_t id) {
    return (int) syscall(SEM_WAIT, (uint64) id);
}

// 0x24
int sem_signal(sem_t id) {
    return (int) syscall(SEM_SIGNAL, (uint64) id);
}

// 0x25
int sem_wait_n(sem_t id, unsigned n) {
    return (int) syscall(SEM_WAIT_N, (uint64) id, (uint64) n);;
}

// 0x26
int sem_signal_n(sem_t id, unsigned n) {
    return (int) syscall(SEM_SIGNAL_N, (uint64) id, (uint64) n);
}

// 0x31
int time_sleep (time_t) {
    return 0;
}

// 0x41
char getc() {
    return (char) syscall(GETC);
}

// 0x42
void putc(char c) {
    syscall(PUTC, (uint64) c);
}

// 0x50
int get_thread_id() {
    return (int) syscall(GET_THREAD_ID);
}

// 0x51
void thread_join(thread_t handle) {
    syscall(THREAD_JOIN, (uint64) handle);
}
