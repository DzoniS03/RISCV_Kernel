//
// Created by os on 6/21/26.
//

#include "../h/tcb.hpp"
#include "../h/riscv.hpp"
#include "../h/syscall_cpp.hpp"

TCB* TCB::running = nullptr;
uint64 TCB::timeSliceCounter = 0;
int TCB::ID = 0;

TCB* TCB::createThread(Body body, void* args) {
    return new TCB(body, args, DEFAULT_TIME_SLICE);
}

void TCB::yield() {
    __asm__ volatile ("li a0, 0x13");
    __asm__ volatile ("ecall");
}

void TCB::dispatch() {
    TCB* old = running;
    if (!old->isFinished() && !old->isSemBlocked()) { Scheduler::put(old); }
    running = Scheduler::get();

    TCB::contextSwitch(&old->context, &running->context);
}

void TCB::threadWrapper() {
    Riscv::popSppSpie();
    running->body(running->args);
    running->setFinished(true);
    running->releaseAll();
    Thread::startFromQueue();
    TCB::yield();
}

void TCB::join(TCB *handle) {
    if (!handle->isFinished()) {
        running->block(1);
        handle->joined.addLast(running);
    }
}

void TCB::releaseAll() {
    while (joined.peekFirst()) {
        TCB* thr = this->joined.removeFirst();
        thr->unblock();
        Scheduler::put(thr);
    }
}
