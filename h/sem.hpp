//
// Created by os on 6/29/26.
//

#ifndef PROJECT_BASE_SEM_HPP
#define PROJECT_BASE_SEM_HPP

#include "../h/list.hpp"

class TCB;

class Sem {
public:
    static Sem* open(unsigned n);
    int close();
    int wait();
    int signal();
    int wait_n(unsigned n);
    int signal_n(unsigned n);

    enum SemStatus { SEM_ACTIVE, SEM_INACTIVE };

    // int getSemVal() const { return val; }
    // int getBlockedQueueSize() {return blockedQueue.count();}
    // void removeBlockedThread(TCB* thread);

    ~Sem() { close(); };

private:
    Sem(unsigned init = 1) : val(init), status(SEM_ACTIVE) { }

    int val;
    SemStatus status;
    List<TCB> blockedQueue;

    // paired semaphores
    // List<Sem> paired;
};


#endif //PROJECT_BASE_SEM_HPP
