//
// Created by os on 6/28/26.
//

#ifndef PROJECT_BASE_SYSCALL_CPP_HPP
#define PROJECT_BASE_SYSCALL_CPP_HPP

#include "list.hpp"
#include "../h/syscall_c.h"

class Thread {
public:
    Thread (void (*body)(void*), void* arg);
    virtual ~Thread ();

    int start ();

    static void dispatch ();
    static int sleep (time_t);

    static void setRunning(Thread* thread);
    static void startFromQueue();
    static void setMaximumThreads(int num_of_threads = 5);

    void join();

protected:
    Thread ();
    virtual void run () {}

private:
    thread_t myHandle;
    void (*body)(void*);
    void* arg;
    static void runWrapper(void* arg);

    static int max_number;
    static int currently_running;
    static List<Thread> waiting_threads;
};

class Semaphore {
public:
    Semaphore (unsigned init = 1);
    virtual ~Semaphore ();

    int wait ();
    int signal ();
    int wait_n (int n);
    int signal_n (int n);

private:
    sem_t myHandle;
};

class Console {
public:
    static char getc ();
    static void putc (char);
};


#endif //PROJECT_BASE_SYSCALL_CPP_HPP
