#include "MemoryMgr.h"

#include <new>
#include <stdlib.h>

void* CMemoryMgr::Malloc(size_t size, uint32)
{
    return malloc(size);
}

void CMemoryMgr::Free(void* pMem)
{
    free(pMem);
}

void* CMemoryMgr::Realloc(void* pMem, size_t size, uint32)
{
    return realloc(pMem, size);
}

void* CMemoryMgr::Calloc(size_t numObj, size_t sizeObj, uint32)
{
    return calloc(numObj, sizeObj);
}

void* CMemoryMgr::MallocAlign(size_t size, size_t align, uint32)
{
    void* memAddr = Malloc(size + align, 0);
    if (memAddr == NULL)
        return NULL;

    void* pAlignedMem = (void*)(((uintptr_t)memAddr + align) & ~(align - 1));
    *((void**)pAlignedMem - 1) = memAddr;

    return pAlignedMem;
}

void CMemoryMgr::FreeAlign(void* pMem)
{
    void* pAddr = *((void**)pMem - 1);

    Free(pAddr);
}

// every new and delete of the game and the libraries linked in it. the array, nothrow and sized ones call these
void* operator new(size_t size)
{
    // new gives a pointer for nothing too
    void* pMem = CMemoryMgr::Malloc(size ? size : 1, 0);
    if (pMem == NULL)
        throw std::bad_alloc();
    return pMem;
}

void operator delete(void* pMem) noexcept
{
    CMemoryMgr::Free(pMem);
}

// for the types aligned past 16 bytes
void* operator new(size_t size, std::align_val_t align)
{
    void* pMem = CMemoryMgr::MallocAlign(size, (size_t)align, 0);
    if (pMem == NULL)
        throw std::bad_alloc();
    return pMem;
}

void operator delete(void* pMem, std::align_val_t) noexcept
{
    if (pMem)
        CMemoryMgr::FreeAlign(pMem);
}
