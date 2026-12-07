#ifndef PROJECT_BASE_MEM_HPP
#define PROJECT_BASE_MEM_HPP

#include "../lib/hw.h"

// singleton klasa za alokaciju/dealokaciju
class MemoryAllocator {
public:
    static void* mem_alloc(size_t size);
    static int mem_free(void* ptr);
    static void init();

    MemoryAllocator(const MemoryAllocator&) = delete;
    MemoryAllocator& operator=(const MemoryAllocator&) = delete;

private:
    static int alloc(int bytes_size);

    MemoryAllocator() = default;
    ~MemoryAllocator() = default;

    static int* memMap;
    static int numOfBlocks;
    static uint64 start;
};

#endif //PROJECT_BASE_MEM_HPP
