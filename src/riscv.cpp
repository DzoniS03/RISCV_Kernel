//
// Created by marko on 20.4.22..
//

#include "../h/riscv.hpp"

void Riscv::popSppSpie() {
   __asm__ volatile ("csrw sepc, ra");
   mc_sstatus(SSTATUS_SPP);
   __asm__ volatile ("sret");
}
