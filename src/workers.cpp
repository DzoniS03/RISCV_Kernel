#include "../lib/hw.h"
#include "../h/tcb.hpp"
#include "../h/print.hpp"

void workerBodyA()
{
    for (uint64 i = 0; i < 10; i++)
    {
        kprintString("A: i=");
        kprintInteger(i);
        kprintString("\n");
        for (uint64 j = 0; j < 10000; j++)
        {
            for (uint64 k = 0; k < 30000; k++)
            {
                // busy wait
            }
//            TCB::yield();
        }
    }
}

void workerBodyB()
{
    for (uint64 i = 0; i < 16; i++)
    {
        kprintString("B: i=");
        kprintInteger(i);
        kprintString("\n");
        for (uint64 j = 0; j < 10000; j++)
        {
            for (uint64 k = 0; k < 30000; k++)
            {
                // busy wait
            }
//            TCB::yield();
        }
    }
}

static uint64 fibonacci(uint64 n)
{
    if (n == 0 || n == 1) { return n; }
    if (n % 10 == 0) { TCB::yield(); }
    return fibonacci(n - 1) + fibonacci(n - 2);
}

void workerBodyC()
{
    uint8 i = 0;
    for (; i < 3; i++)
    {
        kprintString("C: i=");
        kprintInteger(i);
        kprintString("\n");
    }

    kprintString("C: yield\n");
    __asm__ ("li t1, 7");
    TCB::yield();

    uint64 t1 = 0;
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));

    kprintString("C: t1=");
    kprintInteger(t1);
    kprintString("\n");

    uint64 result = fibonacci(12);
    kprintString("C: fibonaci=");
    kprintInteger(result);
    kprintString("\n");

    for (; i < 6; i++)
    {
        kprintString("C: i=");
        kprintInteger(i);
        kprintString("\n");
    }
//    TCB::yield();
}

void workerBodyD()
{
    uint8 i = 10;
    for (; i < 13; i++)
    {
        kprintString("D: i=");
        kprintInteger(i);
        kprintString("\n");
    }

    kprintString("D: yield\n");
    __asm__ ("li t1, 5");
    TCB::yield();

    uint64 result = fibonacci(16);
    kprintString("D: fibonaci=");
    kprintInteger(result);
    kprintString("\n");

    for (; i < 16; i++)
    {
        kprintString("D: i=");
        kprintInteger(i);
        kprintString("\n");
    }
//    TCB::yield();
}