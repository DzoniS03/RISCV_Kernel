#include "../h/mem.hpp"

// SI k1 zadatak 2, 20.03.2024.

int* MemoryAllocator::memMap = nullptr;
int MemoryAllocator::numOfBlocks = 0;
uint64 MemoryAllocator::start = 0;

// inicijalizacija parametara alokatora
void MemoryAllocator::init() {
    memMap = (int*)HEAP_START_ADDR;
    numOfBlocks = ((uint64)HEAP_END_ADDR - (uint64)HEAP_START_ADDR) / MEM_BLOCK_SIZE;
    start = (uint64)HEAP_START_ADDR + numOfBlocks * sizeof(int);

    for (int i = 0; i < numOfBlocks; i++) {
        memMap[i] = 0;
    }
    memMap[0] = numOfBlocks;
}

/*
Implementirati funkciju alloc koja treba da alocira deo memorije zadate velicine size
susednih blokova po first fit algoritmu i vrati redni broj prvog bloka koji je alociran,
a u slučaju da slobodnog prostora nema, vraća -1.
*/
int abs(int a) { return a > 0 ? a : -a; }

int MemoryAllocator::alloc(int bytes_size) {
    int blocks_size = (bytes_size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    if (blocks_size < 0 || blocks_size > numOfBlocks) return -1;

    for (int i = 0; i < numOfBlocks; i += abs(memMap[i])) {
        if (memMap[i] >= blocks_size) {
            if (memMap[i] > blocks_size) memMap[i + blocks_size] = memMap[i] - blocks_size;
            memMap[i] = -blocks_size;
            return i;
        }
    }
    return -1;
}

// metoda omotac za alloc, tj. mem_alloc
void* MemoryAllocator::mem_alloc(size_t size) {
    int block_index = alloc(size);
    if (block_index == -1) return nullptr;
    return (void*)(start + block_index * MEM_BLOCK_SIZE);
}

// metoda za oslobadjanje memorije pocevsi od bloka koji sadrzi *ptr
int MemoryAllocator::mem_free(void *ptr) {
    if (ptr == nullptr) return -1;
    int block_index = ((uint64)ptr - start) / MEM_BLOCK_SIZE;
    if (memMap[block_index] >= 0) return -1;
    memMap[block_index] = -memMap[block_index];

    // spajanje sa narednim blokom ako je slobodan (i svim narednim dokle god su slobodni)
    int next = block_index + memMap[block_index];
    while (next < numOfBlocks && memMap[next] > 0) {
        memMap[block_index] += memMap[next];
        memMap[next] = 0;
        next = block_index + memMap[block_index];
    }

    // spajanje sa prethodinim blokom ako je slobodan
    int prev = 0;
    while (prev < block_index) {
        int step = abs(memMap[prev]);
        if (step == 0) break;           // guard
        int candidate = prev + step;
        if (candidate == block_index) { // prev je direktni prethodnik
            if (memMap[prev] > 0) {     // ako je slobodan - spoji
                memMap[prev] += memMap[block_index];
                memMap[block_index] = 0;
            }
            break;
        }
        prev = candidate;
    }

    return 0;
}