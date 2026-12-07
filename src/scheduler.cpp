//
// Created by marko on 20.4.22..
//

#include "../h/scheduler.hpp"

List<TCB> Scheduler::readyThreadsQueue;

TCB *Scheduler::get() {
    return readyThreadsQueue.removeFirst();
}

void Scheduler::put(TCB* tcb) {
    readyThreadsQueue.addLast(tcb);
}