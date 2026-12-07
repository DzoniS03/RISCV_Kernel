//
// Created by os on 6/28/26.
//

#include "../h/syscall_cpp.hpp"
#include "../h/print.hpp"

#include "../h/tcb.hpp"

// Operators

void* operator new(size_t n) {
    return mem_alloc(n);
}

void* operator new[](size_t n) {
    return mem_alloc(n);
}

void operator delete(void* p) noexcept {
    mem_free(p);
}

void operator delete[](void* p) noexcept {
    mem_free(p);
}

// Thread

List<Thread> Thread::waiting_threads;
int Thread::currently_running = 0;
int Thread::max_number = 0;

void Thread::setRunning(Thread *thread) {
    TCB::running = (TCB*) thread->myHandle;
}

void Thread::setMaximumThreads(int num_of_threads) {
    max_number = num_of_threads;
}

void Thread::startFromQueue() {
    if (waiting_threads.peekFirst()) {
        Thread* thread = waiting_threads.removeFirst();
        thread_create(&thread->myHandle, thread->body, thread->arg);
    } else currently_running--;
}

Thread::Thread(void (*body)(void*), void* arg) {
    this->myHandle = nullptr;
    this->body = body;
    this->arg = arg;
}

Thread::Thread() {
    this->myHandle = nullptr;
    this->body = &Thread::runWrapper;
    this->arg = this;
}

Thread::~Thread() { }

int Thread::start() {
    if (currently_running >= max_number) {
        waiting_threads.addLast(this);
        kprintString("Added");
    } else {
        currently_running++;
        thread_create(&myHandle, body, arg);
        kprintString("Created");
    }
    // return thread_create(&myHandle, body, arg);
    return 0;
}

void Thread::dispatch() {
    thread_dispatch();
}

void Thread::join() {
    thread_join(myHandle);
}

int Thread::sleep(time_t period) {
    return time_sleep(period);
}

void Thread::runWrapper(void* arg) {
    if (arg == nullptr) return;
    Thread* thread = (Thread*) arg;
    thread->run();
}

// Semaphore

Semaphore::Semaphore(unsigned int init) {
    sem_open(&myHandle, init);
}

int Semaphore::wait() {
    return sem_wait(myHandle);
}

int Semaphore::signal() {
    return sem_signal(myHandle);
}

int Semaphore::wait_n(int n) {
    if (n <= 0) return -1;
    return sem_wait_n(myHandle, n);
}

int Semaphore::signal_n(int n) {
    if (n <= 0) return -1;
    return sem_signal_n(myHandle, n);
}

Semaphore::~Semaphore() {
    sem_close(myHandle);
}

// Console

char Console::getc() {
    return ::getc();
}

void Console::putc(char c) {
    ::putc(c);
}