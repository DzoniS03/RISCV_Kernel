#ifndef PROJECT_BASE_SYSCALL_C_HPP
#define PROJECT_BASE_SYSCALL_C_HPP

#include "../lib/hw.h"

enum SysCallCode : uint64 {
    MEM_ALLOC       = 0x01,
    MEM_FREE        = 0x02,
    THREAD_CREATE   = 0x11,
    THREAD_EXIT     = 0x12,
    THREAD_DISPATCH = 0x13,
    SEM_OPEN        = 0x21,
    SEM_CLOSE       = 0x22,
    SEM_WAIT        = 0x23,
    SEM_SIGNAL      = 0x24,
    SEM_WAIT_N      = 0x25,
    SEM_SIGNAL_N    = 0x26,
    GETC            = 0x41,
    PUTC            = 0x42,

    GET_THREAD_ID   = 0x50,
    THREAD_JOIN     = 0x51
};

// 0x01
void* mem_alloc (size_t size);

// 0x02
int mem_free (void* ptr);

class _thread;
typedef _thread* thread_t;

// 0x11
int thread_create (thread_t* handle, void(start_routine)(void*), void* arg);

// 0x12
int thread_exit ();

// 0x13
void thread_dispatch ();

class _sem;
typedef _sem* sem_t;

// 0x21
int sem_open (sem_t* handle, unsigned init);

// 0x22
int sem_close (sem_t handle);

// 0x23
int sem_wait (sem_t id);

// 0x24
int sem_signal (sem_t id);

// 0x25
int sem_wait_n (sem_t id, unsigned n);

// 0x26
int sem_signal_n (sem_t id, unsigned n);

typedef unsigned long time_t;

// 0x31
int time_sleep (time_t);

const int EOF = -1;

// 0x41
char getc ();

// 0x42
void putc (char c);

// 0x50
int get_thread_id();

// 0x51
void thread_join(thread_t handle);

#endif //PROJECT_BASE_SYSCALL_C_HPP
