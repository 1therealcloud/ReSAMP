// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "../Templates/Pool.h"


// 0xc bytes here: Android's has its database name and keepCPU after these
typedef struct
{
    rw::TexDictionary* pTxd;
    int16 refCount;
    int16 parentId;
    uint32 m_hashKey;
} TxdDef;

// the texture dictionary slots (RESOURCE_ID_COL - RESOURCE_ID_TXD); Android's name, which its text marks as its own
// and not confirmed
#define TXDSTORE_SIZE 5000

class CTxdStore
{
private:
    static CPool<TxdDef, TxdDef>* ms_pTxdPool;

public:
    static rw::TexDictionary* ms_pStoredTxd;

private:
    static int32 ms_lastSlotFound;

public:
    static void Initialise();
    static void Shutdown();
    static void GameShutdown();
    static bool PluginAttach();
    static int32 AddTxdSlot(const char* pName);
    static void RemoveTxdSlot(int32 index);
    static bool IsValidSlot(int32 index)
    {
        return ms_pTxdPool->GetSlot(index) != NULL;
    }
    static rw::TexDictionary* GetTxd(int32 index)
    {
        return ms_pTxdPool->GetSlot(index)->pTxd;
    }
    static void SetParentTxdSlot(int32 index, int32 parent)
    {
        ms_pTxdPool->GetSlot(index)->parentId = parent;
    }
    static int32 GetParentTxdSlot(int32 index)
    {
        return ms_pTxdPool->GetSlot(index)->parentId;
    }
    static int32 FindTxdSlot(const char* pName);
    // the name key of the slot the dictionary is loaded in
    static bool GetTxdKey(rw::TexDictionary* pTxd, uint32* pKey);
    static void Create(int32 index);
    static bool LoadTxd(int32 index, const char* pFilename);
    static bool LoadTxd(int32 index, rw::Stream* pStream);
    static bool StartLoadTxd(int32 index, rw::Stream* pStream);
    static bool FinishLoadTxd(int32 index, rw::Stream* pStream);
    static void RemoveTxd(int32 index);
    static void SetCurrentTxd(int32 index);
    static void PushCurrentTxd();
    static void PopCurrentTxd();
    static void AddRef(int32 index);
    static void RemoveRef(int32 index);
    static void RemoveRefWithoutDelete(int32 index);
    static int32 GetNumRefs(int32 index);
    static int32 GetSpecialTxdSlot(int32 index);
    static rw::Texture* TxdStoreFindCB(const char* pTexname);

private:
    static void SetTxdParent(rw::TexDictionary* pTxd, rw::TexDictionary* pParent);
    static rw::TexDictionary* GetTxdParent(rw::TexDictionary* pTxd);
    static void SetupTxdParent(int32 index);
};
