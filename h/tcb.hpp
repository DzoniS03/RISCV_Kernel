#ifndef PROJECT_BASE_CCB_HPP
#define PROJECT_BASE_CCB_HPP

#include "../lib/hw.h"
#include "../h/scheduler.hpp"
#include "../h/riscv.hpp"
#include "../h/sem.hpp"

extern "C" void handleSupervisorTrap(Registers* registersContext);

// Thread Control Block
class TCB {
public:
    static TCB* running;
    using Body = void (*)(void*);

    bool isFinished() const { return finished; }
    void setFinished(bool finished) { TCB::finished = finished; }
    uint64 getTimeSlice() const { return timeSlice; }
    void block(int amount) { sem_blocked = true; semWaitAmount = amount; }
    void unblock() { sem_blocked = false; }
    bool isSemBlocked() const { return sem_blocked; }
    int getSemWaitAmount() const { return semWaitAmount; }

    static int ID;
    static int getMyID() { return running->myID; }

    static TCB* createThread(Body body, void* args);
    static void yield();

    friend void handleSupervisorTrap(Registers* registersContext);

    ~TCB() { finished = true; delete[] stack; }

private:
    TCB(Body body, void* args, uint64 timeSlice) :
        body(body),
        args(args),
        stack(body != nullptr ? new uint64[DEFAULT_STACK_SIZE] : nullptr),
        context({ (uint64) &threadWrapper, stack != nullptr ? (uint64) &stack[DEFAULT_STACK_SIZE] : 0 }),
        finished(false),
        timeSlice(timeSlice),
        sem(nullptr),
        sem_blocked(false),
        semWaitAmount(0),
        myID(ID++) {
        if (body != nullptr) { Scheduler::put(this); }
    }

    struct Context {
        uint64 ra;
        uint64 sp;
    };

    Body body;
    void* args;
    uint64* stack;
    Context context;
    bool finished;
    uint64 timeSlice;
    Sem* sem;
    bool sem_blocked;
    int semWaitAmount;

    friend class Riscv;

    static uint64 timeSliceCounter;

    int myID;

    static void threadWrapper();
    static void dispatch();
    static void contextSwitch(Context* oldContext, Context* runningContext);

    static void join(TCB* handle);
    void releaseAll();
    List<TCB> joined;
};

#endif //PROJECT_BASE_CCB_HPP
