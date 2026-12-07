#include "../h/mem.hpp"
#include "../h/tcb.hpp"
#include "../test/printing.hpp"
#include "../h/print.hpp"
#include "../h/syscall_c.h"
#include "../h/syscall_cpp.hpp"

extern "C" void supervisorTrap();
extern void userMain();

void mainWrapper(void* args) {
    userMain();
}

class A : public Thread {
public:
    A() : Thread() {}

    void run() override {
        workA();
    }

    void workA() {
        int id = get_thread_id();
        printString("Thread id = ");
        printInt(id);
        printString(": START!\n");

        for (int i = 0; i < 5; i++) {
            int id = get_thread_id();
            printString("Thread id = ");
            printInt(id);
            printString(": Hello!\n");
            for (int j = 0; j < 10000000 * id; j++) { }
        }
        printString("Thread id = ");
        printInt(id);
        printString(": END!\n");
    }
};


int main() {

    Riscv::w_stvec((uint64) &supervisorTrap);
    MemoryAllocator::init();

    TCB* threads[3];
    threads[0] = TCB::createThread(nullptr, nullptr);
    TCB::running = threads[0];
    threads[1] = TCB::createThread(&mainWrapper, nullptr);

    Riscv::ms_sstatus(Riscv::SSTATUS_SIE);

    while (!threads[1]->isFinished()) {
        TCB::yield();
        //thread_dispatch();
    }

    Riscv::mc_sstatus(Riscv::SSTATUS_SIE);

    for (auto &thread : threads) {
        delete thread;
    }

    kprintString("\nProgram finished successfully!\n");

    return 0;

    // Thread* threads[20];
    // MemoryAllocator::init();
    // Riscv::w_stvec((uint64) &supervisorTrap);
    // Riscv::ms_sstatus(Riscv::SSTATUS_SIE);
    //
    // Thread::setMaximumThreads(3);
    //
    // TCB* mainTCB = TCB::createThread(nullptr, nullptr);
    // TCB::running = mainTCB;
    // kprintString("Main created! - MaxThreads\n");
    //
    // for (int i = 0; i < 20; i++) {
    //     threads[i] = new A();
    // }
    //
    // for (auto & thread : threads) {
    //     thread->start();
    // }
    //
    // for (auto & thread : threads) {
    //     thread->join();
    // }
    //
    // kprintString("Main finished!\n");
    // Riscv::mc_sstatus(Riscv::SSTATUS_SIE);
    // return 0;

}