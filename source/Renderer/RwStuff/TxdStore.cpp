#include "TxdStore.h"

#include "../../Core/Archive/ArchiveFiles.h"
#include "../../Core/KeyGen.h"
#include "../../Core/Log.h"
#include "../../Core/Platform/platform.h"

#include <mutex>

#include <map>
#include <stdio.h>

#define rwID_TXDPARENTPLUGIN 0x0253F2F5

#include "Handy.h"
#include "MobileTextures.h"
#include "TexDb.h"
#include "TxdLoad.h"

struct STxdPlugin
{
    rw::TexDictionary* pParent;
    int32 mobileSlot;            // its slot if its textures are the mobile game's, else -1
};
static int32 ms_txdPluginOffset;
// the streaming's thread puts the mobile game's textures in the txds while the game looks in them
static std::mutex s_mobileLock;
// the slots by their names' keys, of the same names the first added is found
static std::multimap<uint32, int32> s_slots;
static thread_local rw::TexDictionary* s_pStoredTxd;
static thread_local rw::Texture* (*s_pFindTexture)(const char* pTexname);
CPool<TxdDef, TxdDef>* CTxdStore::ms_pTxdPool;
static int16 gSpecialSlots[4];
static void (*s_pUnusedCB)(int32 index);

static STxdPlugin* GetTxdPlugin(void* pTxd)
{
    return (STxdPlugin*)((uint8*)pTxd + ms_txdPluginOffset);
}

void* TxdParentConstructor(void* pTxd, int32 offset, int32 size)
{
    GetTxdPlugin(pTxd)->pParent = NULL;
    GetTxdPlugin(pTxd)->mobileSlot = -1;
    return pTxd;
}

void* TxdParentDestructor(void* pTxd, int32 offset, int32 size)
{
    return pTxd;
}

void* TxdParentCopyConstructor(void* pDestTxd, void* pSrcTxd, int32 offset, int32 size)
{
    *GetTxdPlugin(pDestTxd) = *GetTxdPlugin(pSrcTxd);
    return pDestTxd;
}

rw::Texture* TxdStoreLoadCB(const char* pTexname, const char* pMaskName);

void CTxdStore::Initialise(void (*pUnusedCB)(int32 index))
{
    s_pUnusedCB = pUnusedCB;
    if (ms_pTxdPool == NULL)
        ms_pTxdPool = new CPool<TxdDef, TxdDef>(TXDSTORE_SIZE, "TexDictionary");

    for (int32 i = 0; i < 4; i++)
        gSpecialSlots[i] = AddTxdSlot("*");

    rw::Texture::findCB = TxdStoreFindCB;
    rw::Texture::readCB = TxdStoreLoadCB;
    CMobileTextures::Initialise();
}

bool CTxdStore::PluginAttach()
{
    int plugInSize = sizeof(STxdPlugin);
    ms_txdPluginOffset = rw::TexDictionary::registerPlugin(plugInSize, rwID_TXDPARENTPLUGIN, TxdParentConstructor, TxdParentDestructor, TxdParentCopyConstructor);

    return ms_txdPluginOffset != -1;
}

void CTxdStore::Shutdown()
{
    delete ms_pTxdPool;
    CMobileTextures::Shutdown();
}

void CTxdStore::GameShutdown()
{
    for (int32 i = 0; i < TXDSTORE_SIZE; i++)
    {
        if (IsValidSlot(i) && GetNumRefs(i) == 0)
            RemoveTxdSlot(i);
    }
}

int32 CTxdStore::AddTxdSlot(const char* pName)
{
    TxdDef* pTxdDef = ms_pTxdPool->New();

    pTxdDef->pTxd = NULL;
    pTxdDef->refCount = 0;
    pTxdDef->parentId = -1;
    pTxdDef->bInterface = false;

    pTxdDef->m_hashKey = CKeyGen::GetUppercaseKey(pName);
    StrCopy(pTxdDef->name, pName);

    int32 index = ms_pTxdPool->GetJustIndex(pTxdDef);
    s_slots.emplace(pTxdDef->m_hashKey, index);
    return index;
}

void CTxdStore::RemoveTxdSlot(int32 index)
{
    TxdDef* pTxdDef = ms_pTxdPool->GetSlot(index);

    if (pTxdDef->pTxd)
        pTxdDef->pTxd->destroy();

    auto range = s_slots.equal_range(pTxdDef->m_hashKey);
    for (auto it = range.first; it != range.second; ++it)
    {
        if (it->second == index)
        {
            s_slots.erase(it);
            break;
        }
    }

    ms_pTxdPool->Delete(pTxdDef);
}

int32 CTxdStore::FindTxdSlot(const char* pName)
{
    const uint32 key = CKeyGen::GetUppercaseKey(pName);
    auto it = s_slots.lower_bound(key);
    return it != s_slots.end() && it->first == key ? it->second : -1;
}

bool CTxdStore::LoadTxd(int32 index, const char* pFilename)
{
    char path[260];
    rw::Stream* pStream;

    StrPrintf(path, "%s", pFilename);

    // the original tried a missing file again forever. the mobile game has no .txd files, its database has their textures
    pStream = CMobileTextures::IsActive() && !PathExists(path) && !ArchiveGetFile(path, NULL) ? NULL : StreamOpenFileRead(path);

    bool bResult = false;
    if (pStream)
    {
        bResult = LoadTxd(index, pStream);
        if (!bResult)
            CFileMgr::LogError("txd couldn't be read: %s", path);
        StreamClose(pStream);
    }

    // an empty one, the callers make it current and look for textures in it
    if (!bResult)
    {
        ms_pTxdPool->GetSlot(index)->pTxd = rw::TexDictionary::create();
        ms_pTxdPool->GetSlot(index)->bInterface = true;
        SetMobileTextures(index);
    }

    return bResult;
}

void CTxdStore::SetupTxdParent(int32 index)
{
    TxdDef* pTxdDef = ms_pTxdPool->GetSlot(index);

    if (pTxdDef->parentId != -1)
    {
        TxdDef* pParentTxdDef = ms_pTxdPool->GetSlot(pTxdDef->parentId);

        SetTxdParent(pTxdDef->pTxd, pParentTxdDef->pTxd);
        AddRef(pTxdDef->parentId);
    }
}

rw::TexDictionary* CTxdStore::ReadTxd(rw::Stream* pStream)
{
    return rw::findChunk(pStream, rw::ID_TEXDICTIONARY, NULL, NULL) ? RwTexDictionaryGtaStreamRead(pStream) : NULL;
}

void CTxdStore::SetTxd(int32 index, rw::TexDictionary* pTxd)
{
    ms_pTxdPool->GetSlot(index)->pTxd = pTxd;
    SetupTxdParent(index);
}

bool CTxdStore::LoadTxd(int32 index, rw::Stream* pStream)
{
    rw::TexDictionary* pTxd = ReadTxd(pStream);
    if (pTxd)
        SetTxd(index, pTxd);
    return pTxd != NULL;
}

void CTxdStore::Create(int32 index)
{
    TxdDef* pTxdDef = ms_pTxdPool->GetSlot(index);

    pTxdDef->pTxd = rw::TexDictionary::create();
}

void CTxdStore::CreateEmpty(int32 index)
{
    Create(index);
    SetupTxdParent(index);
    SetMobileTextures(index);
}

void CTxdStore::SetMobileTextures(int32 index)
{
    if (!CMobileTextures::IsActive())
        return;
    TxdDef* pTxdDef = ms_pTxdPool->GetSlot(index);
    GetTxdPlugin(pTxdDef->pTxd)->mobileSlot = index;

    // what's asked for its first texture has it from the start
    char buffer[32];
    if (const char* pName = CMobileTextures::GetTxdTexture(pTxdDef->name, buffer, sizeof(buffer)))
        FindTexture(pTxdDef->pTxd, pName);
}

rw::Texture* RemoveIfRefCountIsGreaterThanOne(rw::Texture* pTexture, void* pData)
{
    if (pTexture->refCount > 1)
    {
        pTexture->destroy();
        pTexture->dict->remove(pTexture);
    }

    return pTexture;
}

void CTxdStore::RemoveTxd(int32 index)
{
    TxdDef* pTxdDef = ms_pTxdPool->GetSlot(index);

    if (pTxdDef->pTxd)
    {
        FORLIST(lnk, pTxdDef->pTxd->textures) if (!RemoveIfRefCountIsGreaterThanOne(rw::Texture::fromDict(lnk), NULL)) break;
        pTxdDef->pTxd->destroy();
    }

    if (pTxdDef->parentId != -1)
        RemoveRef(pTxdDef->parentId);

    pTxdDef->pTxd = NULL;
}

bool CTxdStore::GetTxdKey(rw::TexDictionary* pTxd, uint32* pKey)
{
    if (pTxd == NULL)
        return false;

    for (int32 i = 0; i < ms_pTxdPool->GetSize(); i++)
    {
        TxdDef* pTxdDef = ms_pTxdPool->GetSlot(i);

        if (pTxdDef && pTxdDef->pTxd == pTxd)
        {
            *pKey = pTxdDef->m_hashKey;
            return true;
        }
    }
    return false;
}

void CTxdStore::SetCurrentTxd(int32 index)
{
    TxdDef* pTxdDef = ms_pTxdPool->GetSlot(index);

    rw::TexDictionary::setCurrent(pTxdDef->pTxd);
}

void CTxdStore::PushCurrentTxd()
{
    s_pStoredTxd = rw::TexDictionary::getCurrent();
}

void CTxdStore::PopCurrentTxd()
{
    rw::TexDictionary::setCurrent(s_pStoredTxd);
    s_pStoredTxd = NULL;
}

void CTxdStore::AddRef(int32 index)
{
    TxdDef* pTxdDef = ms_pTxdPool->GetSlot(index);

    pTxdDef->refCount++;
}

void CTxdStore::RemoveRef(int32 index)
{
    TxdDef* pTxdDef = ms_pTxdPool->GetSlot(index);

    pTxdDef->refCount--;

    if (pTxdDef->refCount <= 0)
        s_pUnusedCB(index);
}

void CTxdStore::RemoveRefWithoutDelete(int32 index)
{
    TxdDef* pTxdDef = ms_pTxdPool->GetSlot(index);

    pTxdDef->refCount--;
}

int32 CTxdStore::GetNumRefs(int32 index)
{
    TxdDef* pTxdDef = ms_pTxdPool->GetSlot(index);

    return pTxdDef->refCount;
}

int32 CTxdStore::GetSpecialTxdSlot(int32 index)
{
    return gSpecialSlots[index];
}

void CTxdStore::SetTxdParent(rw::TexDictionary* pTxd, rw::TexDictionary* pParent)
{
    GetTxdPlugin(pTxd)->pParent = pParent;
}

rw::TexDictionary* CTxdStore::GetTxdParent(rw::TexDictionary* pTxd)
{
    return GetTxdPlugin(pTxd)->pParent;
}

rw::Texture* TxdStoreLoadCB(const char* pTexname, const char* pMaskName)
{
    rw::TexDictionary* pCurrent = rw::TexDictionary::getCurrent();
    for (int32 i = 0; CLog::IsDebug() && pCurrent && *pTexname && i < TXDSTORE_SIZE; i++)
    {
        // an empty one stands for a missing file, that's logged already
        if (CTxdStore::IsValidSlot(i) && CTxdStore::GetTxd(i) == pCurrent)
        {
            if (!pCurrent->textures.isEmpty())
                CFileMgr::LogWarning("no texture \"%s\" in txd \"%s\"", pTexname, CTxdStore::GetTxdName(i));
            break;
        }
    }
    return NULL;
}

void CTxdStore::SetFindTexture(rw::Texture* (*pFind)(const char* pTexname))
{
    s_pFindTexture = pFind;
}

// unless the other thread was first
static rw::Texture* AddMobileTexture(rw::TexDictionary* pTxd, rw::Texture* pTexture)
{
    if (!pTexture)
        return NULL;
    std::lock_guard<std::mutex> lock(s_mobileLock);
    if (rw::Texture* pFound = pTxd->find(pTexture->name))
    {
        pTexture->destroy();
        return pFound;
    }
    pTxd->addFront(pTexture);
    return pTexture;
}

rw::Texture* CTxdStore::FindTexture(rw::TexDictionary* pTxd, const char* pTexname)
{
    const int32 slot = GetTxdPlugin(pTxd)->mobileSlot;
    if (slot == -1)
        return pTxd->find(pTexname);
    {
        std::lock_guard<std::mutex> lock(s_mobileLock);
        if (rw::Texture* pTexture = pTxd->find(pTexname))
            return pTexture;
    }
    const TxdDef* pTxdDef = ms_pTxdPool->GetSlot(slot);
    return AddMobileTexture(pTxd, CMobileTextures::Load(pTexname, pTxdDef->name, pTxdDef->bInterface));
}

rw::Texture* CTxdStore::FindTexture(rw::TexDictionary* pTxd, uint32 nameKey)
{
    if (GetTxdPlugin(pTxd)->mobileSlot == -1)
        return RwTexDictionaryFindHashNamedTexture(pTxd, nameKey);
    {
        std::lock_guard<std::mutex> lock(s_mobileLock);
        if (rw::Texture* pTexture = RwTexDictionaryFindHashNamedTexture(pTxd, nameKey))
            return pTexture;
    }
    return AddMobileTexture(pTxd, CMobileTextures::Load(nameKey));
}

rw::Texture* CTxdStore::TxdStoreFindCB(const char* pTexname)
{
    if (s_pFindTexture)
        return s_pFindTexture(pTexname);

    rw::TexDictionary* pCurrent = rw::TexDictionary::getCurrent();

    while (pCurrent)
    {
        rw::Texture* pTexture = FindTexture(pCurrent, pTexname);

        if (pTexture)
        {
            TexDbTextureFound(pTexture, pTexname);
            return pTexture;
        }

        pCurrent = GetTxdParent(pCurrent);
    }

    return NULL;
}

int32 CTxdStore::GetNumLoaded()
{
    int32 numLoaded = 0;
    for (int32 i = 0; i < ms_pTxdPool->GetSize(); i++)
    {
        TxdDef* pDef = ms_pTxdPool->GetSlot(i);
        if (pDef && pDef->pTxd)
            numLoaded++;
    }
    return numLoaded;
}
