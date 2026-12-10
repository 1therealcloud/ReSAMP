#pragma once

#include "../Core/dma.h"

#include <stddef.h>

class CMemoryHeap;

#define HEAP_BLOCK_ALIGNMENT 16                                   // every block's size is rounded up to this
#define HEAP_BLOCK_ALIGNMENT_SHIFT 4                              // log2 of HEAP_BLOCK_ALIGNMENT, a size's common size list
#define NUM_COMMON_SIZES 64                                       // m_pCommonSizes' free lists, one per multiple of 16 bytes
#define MAX_COMMON_SIZE (NUM_COMMON_SIZES * HEAP_BLOCK_ALIGNMENT) // 1024, the largest one
#define HEAP_END_FREE_BLOCK_SIZE 0x7fffffff                       // the free list's end marker, larger than any block
#define HEAP_RESTRICTED_MOVE_MAX_GROWTH 1.25f                     // WhereShouldMemoryMove's largest new block, in sizes

struct HeapBlockDesc
{
    size_t blockSize;
    uint8 isAllocated;
    uint8 pad;
    int16 refId;
    uint32 m_debugInfo;
    HeapBlockDesc* m_pPrevBlock;
};

struct HeapFreeBlockDesc
{
    HeapBlockDesc hb;
    HeapFreeBlockDesc* m_pNextFreeBlock;
    HeapFreeBlockDesc* m_pPrevFreeBlock;
    HeapFreeBlockDesc* FindSmallestFreeBlock(int32 size);
    void InsertHeapFreeBlock(HeapFreeBlockDesc* pBlock);
    void InsertOrderedHeapFreeBlock(HeapFreeBlockDesc* pBlock);
    void RemoveHeapFreeBlock();
};

struct CommonSize
{
    HeapFreeBlockDesc m_startBlock;
    HeapFreeBlockDesc m_endBlock;
    int32 m_size;
    void Init(int32 size);
    HeapBlockDesc* Malloc();
    void Free(HeapFreeBlockDesc* pData);
    void PreAlloc(CMemoryHeap&, int32);
};

class CMemoryHeap
{
    uint8* m_pHeap;
    HeapBlockDesc* m_pHeapEnd;
    HeapFreeBlockDesc m_startFreeBlock;
    HeapFreeBlockDesc m_endFreeBlock;
    CommonSize* m_pCommonSizes;
    bool m_restrictMemoryMove;
    int32 m_id;

public:
    CMemoryHeap();
    void Init(void* pBuffer, size_t size, bool bIncludeCommonSizes);
    void Shutdown();
    void PrintMemoryLeaks();
    void* Malloc(size_t size);
    void Free(void* pMem);
    void* Realloc(void* pMem, size_t size);
    void* GetHeapBase() const
    {
        return m_pHeap;
    }
    void* GetHeapEnd() const
    {
        return m_pHeapEnd;
    }
    void* MoveMemory(void* pMem);
    void* MoveMemory(void* pMem, void** ppMemAlign, int32 align);
    void SetRestrictMemoryMove(bool bRestrict)
    {
        m_restrictMemoryMove = bRestrict;
    }
    int32 GetMemoryUsed();
    void SetMemId(int32 id)
    {
        m_id = id;
    }
    int32 GetSizeOfHoles() const;
    int32 GetLargestFreeBlock() const
    {
        return (int32)m_endFreeBlock.m_pPrevFreeBlock->hb.blockSize;
    }

private:
    HeapFreeBlockDesc* AppendFreeBlocks(HeapFreeBlockDesc* pBlock);
    void FillInBlockData(HeapBlockDesc* pBlock, HeapBlockDesc* pNextBlock, const size_t size);
    void RegisterMalloc(HeapBlockDesc* pBlock);
    char* MoveHeapBlock(HeapFreeBlockDesc* pNewBlock, HeapBlockDesc* pOldBlock);
    HeapFreeBlockDesc* WhereShouldMemoryMove(void* pMem);

public:
    static int32 GetMemorySize(void* pMem)
    {
        return (int32)GetHeapBlockFromMemPtr(pMem)->blockSize;
    }
    static int32 GetBlockSize(void* pMem)
    {
        return (int32)(GetHeapBlockFromMemPtr(pMem)->blockSize + sizeof(HeapBlockDesc));
    }
    static int32 GetBlockId(void* pMem)
    {
        return GetHeapBlockFromMemPtr(pMem)->refId;
    }

private:
    static HeapBlockDesc* GetHeapBlockFromMemPtr(void* pMem)
    {
        return (HeapBlockDesc*)pMem - 1;
    }
    static void* GetMemPtrFromHeapBlock(HeapBlockDesc* p)
    {
        return p + 1;
    }
    static HeapFreeBlockDesc* GetHeapFreeBlockFromMemPtr(void* pMem)
    {
        return (HeapFreeBlockDesc*)((HeapBlockDesc*)pMem - 1);
    }
    static HeapBlockDesc* GetNextHeapBlock(HeapBlockDesc* pB)
    {
        return (HeapBlockDesc*)((uint8*)pB + pB->blockSize + sizeof(HeapBlockDesc));
    }
};
