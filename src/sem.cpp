//
// Created by os on 6/29/26.
//

#include "../h/sem.hpp"
#include "../h/tcb.hpp"

Sem* Sem::open(unsigned n) {
    return new Sem(n);
}

int Sem::close() {
    if (status == SEM_INACTIVE) return -1;
    status = SEM_INACTIVE;

    TCB* thread = blockedQueue.removeFirst();
    while (thread != nullptr) {
        thread->unblock();
        Scheduler::put(thread);
        thread = blockedQueue.removeFirst();
    }
    return 0;
}

int Sem::wait() {
    return wait_n(1);
}

int Sem::signal() {
    return signal_n(1);
}

int Sem::wait_n(unsigned n) {
    if (status == SEM_INACTIVE) return -1;

    if (val >= (int) n) {
        val -= n;
        return 0;
    }

    TCB::running->block(n);
    blockedQueue.addLast(TCB::running);
    TCB::yield();

    return status == SEM_INACTIVE ? -1 : 0;
}

int Sem::signal_n(unsigned n) {
    if (status == SEM_INACTIVE) return -1;

    val += (int) n;
    TCB* front = blockedQueue.peekFirst();
    while (front != nullptr && front->getSemWaitAmount() <= val) {
        blockedQueue.removeFirst();
        val -= front->getSemWaitAmount();
        front->unblock();
        Scheduler::put(front);
        front = blockedQueue.peekFirst();
    }

    return 0;
}
