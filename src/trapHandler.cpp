//
// Created by os on 6/28/26.
//

#include "../h/mem.hpp"
#include "../h/riscv.hpp"
#include "../lib/console.h"
#include "../h/tcb.hpp"
#include "../h/print.hpp"

extern "C" void handleSupervisorTrap(Registers* registersContext) {
    uint64 volatile scause = Riscv::r_scause();

    if (scause == 0x0000000000000008UL || scause == 0x0000000000000009UL) {
        // interrupt: nope, cause: environment call from S-mode (9)
        uint64 volatile sepc = Riscv::r_sepc() + 4;
        uint64 volatile sstatus = Riscv::r_sstatus();

        uint64 op_code = registersContext->a0;
        // kprintInteger(op_code);
        // kprintString("|");

        switch (op_code) {
            // void* mem_alloc(size_t size)
            case 0x01: {
                uint64 ret = (uint64) MemoryAllocator::mem_alloc(registersContext->a1 * MEM_BLOCK_SIZE);
                registersContext->a0 = ret;
                break;
            }
            // int mem_free(void* ptr)
            case 0x02: {
                uint64 ret = MemoryAllocator::mem_free((void*) registersContext->a1);
                registersContext->a0 = ret;
                break;
            }
            // int thread_create (thread_t* handle, void(start_routine)(void*), void* arg);
            case 0x11: {
                TCB** handle = (TCB**) registersContext->a1;
                *handle = TCB::createThread((TCB::Body) registersContext->a2, (void*) registersContext->a3);
                if (*handle == nullptr) registersContext->a0 = -1;
                else registersContext->a0 = 0;
                break;
            }
            // int thread_exit()
            case 0x12: {
                TCB::running->setFinished(true);
                TCB::timeSliceCounter = 0;
                TCB::dispatch();
                break;
            }
            // void thread_dispatch()
            case 0x13: {
                TCB::timeSliceCounter = 0;
                TCB::dispatch();
                break;
            }
            // int sem_open(sem_t* handle, unsigned init)
            case 0x21: {
                Sem** handle = (Sem**) registersContext->a1;
                *handle = Sem::open((unsigned) registersContext->a2);
                if (*handle == nullptr) registersContext->a0 = -1;
                else registersContext->a0 = 0;
                break;
            }
            // int sem_close(sem_t handle)
            case 0x22: {
                uint64 ret = (uint64) ((Sem*) registersContext->a1)->close();
                registersContext->a0 = ret;
                break;
            }
            // int sem_wait(sem_t handle)
            case 0x23: {
                uint64 ret = (uint64) ((Sem*) registersContext->a1)->wait();
                registersContext->a0 = ret;
                break;
            }
            // int sem_signal(sem_t handle)
            case 0x24: {
                uint64 ret = (uint64) ((Sem*) registersContext->a1)->signal();
                registersContext->a0 = ret;
                break;
            }
            // int sem_wait_n(sem_t handle, unsigned n)
            case 0x25: {
                unsigned n = (unsigned) registersContext->a2;
                uint64 ret = (uint64) ((Sem*) registersContext->a1)->wait_n(n);
                registersContext->a0 = ret;
                break;
            }
            // int sem_signal_n(sem_t handle, unsigned n)
            case 0x26: {
                unsigned n = (unsigned) registersContext->a2;
                uint64 ret = (uint64) ((Sem*) registersContext->a1)->signal_n(n);
                registersContext->a0 = ret;
                break;
            }
            // int time_sleep (time_t)
            case 0x31: {
                // TODO: will implement someday, hopefully
                break;
            }
            // char getc()
            case 0x41: {
                // Riscv::mc_sie(Riscv::SIE_SSIE);
                registersContext->a0 = (uint64) __getc();
                // Riscv::ms_sie(Riscv::SIE_SSIE);
                break;
            }
            // void putc(char c)
            case 0x42: {
                __putc((char) registersContext->a1);
                break;
            }
            // int get_thread_id()
            case 0x50: {
                registersContext->a0 = (uint64) TCB::getMyID();
                TCB::dispatch();
                break;
            }
            // void thread_join(thread_t handle)
            case 0x51: {
                TCB::join((TCB*) registersContext->a1);
                TCB::dispatch();
                break;
            }
            // nothing ever happens ;-;
            default: {
                break;
            }
        }

        Riscv::w_sstatus(sstatus);
        Riscv::w_sepc(sepc);
    } else if (scause == 0x8000000000000001UL) {
        // interrupt: yes, cause code: supervisor software interrupt (timer)
        Riscv::mc_sip(Riscv::SIP_SSIP);
        // TCB::timeSliceCounter++;
        // if (TCB::timeSliceCounter >= TCB::running->getTimeSlice()) {
        //    uint64 volatile sepc = Riscv::r_sepc();
        //    uint64 volatile sstatus = Riscv::r_sstatus();
        //    TCB::timeSliceCounter = 0;
        //    TCB::dispatch();
        //    Riscv::w_sstatus(sstatus);
        //    Riscv::w_sepc(sepc);
        // }
    } else if (scause == 0x8000000000000009UL) {
        // interrupt: yes, cause code: supervisor external interrupt (console)
        uint64 volatile sepc = Riscv::r_sepc();
        uint64 volatile sstatus = Riscv::r_sstatus();
        console_handler();
        Riscv::w_sstatus(sstatus);
        Riscv::w_sepc(sepc);
    } else {
        uint64 volatile sepc = Riscv::r_sepc();
        uint64 volatile sstatus = Riscv::r_sstatus();

        kprintString("Unexpected trap! scause=");
        kprintInteger(scause);
        kprintString(" sepc=");
        kprintInteger(sepc);
        kprintString(" sstatus=");
        kprintInteger(sstatus);
        kprintString("\n");

        uint32 kill_code = 0x5555;
        uint32* end_addr = (uint32*) 0x100000;
        *end_addr = kill_code;
    }
}
