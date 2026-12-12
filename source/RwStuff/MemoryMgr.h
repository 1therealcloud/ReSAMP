#pragma once

// windows.h defines MoveMemory as a macro, it would rename CMemoryMgr::MoveMemory
#undef MoveMemory

#include "../Core/dma.h"

#include <stddef.h>

class CMemoryMgr
{

public:
    static void* Malloc(size_t size, uint32);
    static void* Calloc(size_t numObj, size_t sizeObj, uint32);
    static void* Realloc(void* pMem, size_t size, uint32);
    static void* MallocAlign(size_t size, size_t align, uint32);
    static void Free(void* pMem);
    static void FreeAlign(void* pMem);
    static void InitScratchPad();
    static void* MoveMemory(void* pMem);
    static void* MoveMemory(void* pMem, void** pMemAlign, int32 align);
    static void SetRestrictMemoryMove(bool bRestrict);
    static uint32 GetLargestFreeBlock();
    static uint32 GetSizeOfHoles();
};
