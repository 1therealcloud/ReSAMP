#include "MemoryMgr.h"

#include "../Animation/MemoryHeap.h"
#include "../Maths/Maths.h"

#include <stdlib.h>
#include <string.h>
// the original's file works out Camera.h's constants at startup (855650, #383)
#include "../Core/Camera.h"

// defined in osw.cpp (no header of theirs is known)
#include "../win/osw.h"

static CMemoryHeap gMainHeap;
static CMemoryHeap gSmallHeap;
static CMemoryHeap gScratchPadHeap;

// Android's definitions, the plain ones defined last to first of the original's .bss (c87b10-c87b37), as the
// precompiled header lays out the last defined first. Nothing in the original refers to m_bMallocHintDebugging,
// m_minLargeAllocation, m_largeAllocation or m_idCapture: they're the 16 bytes at c87b20, in an order nothing shows
int32 CMemoryMgr::m_idCapture;
uint32 CMemoryMgr::m_largeAllocation;
uint32 CMemoryMgr::m_minLargeAllocation;
bool CMemoryMgr::m_bMallocHintDebugging;

void CMemoryMgr::Init() {}

void CMemoryMgr::Shutdown() {}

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

void CMemoryMgr::InitScratchPad()
{
    gScratchPadHeap.Init(PC_Scratch, 16384, false);
}

void CMemoryMgr::LockScratchPad() {}

void CMemoryMgr::ReleaseScratchPad() {}

void* CMemoryMgr::MallocAlign(size_t size, size_t align, uint32)
{
    void* memAddr = Malloc(size + align, 0);

    void* pAlignedMem = (void*)(((uintptr_t)memAddr + align) & ~(align - 1));
    *((void**)pAlignedMem - 1) = memAddr;

    return pAlignedMem;
}

void CMemoryMgr::FreeAlign(void* pMem)
{
    void* pAddr = *((void**)pMem - 1);

    Free(pAddr);
}

void* CMemoryMgr::MoveMemory(void* pMem)
{
    return pMem;
}

void* CMemoryMgr::MoveMemory(void* pMem, void** pMemAlign, int32 align)
{
    return pMem;
}

void CMemoryMgr::SetRestrictMemoryMove(bool bRestrict)
{
    gMainHeap.SetRestrictMemoryMove(bRestrict);
    gSmallHeap.SetRestrictMemoryMove(bRestrict);
}

uint32 CMemoryMgr::GetLargestFreeBlock()
{
    return gMainHeap.GetLargestFreeBlock();
}

uint32 CMemoryMgr::GetSizeOfHoles()
{
    return gMainHeap.GetSizeOfHoles() + gSmallHeap.GetSizeOfHoles();
}
