#include "CollisionPlugin.h"

#include "../ModelInfo/ClumpModelInfo.h"
#include "../RwStuff/MemoryMgr.h"
#include "../Vehicles/handlingMgr.h"
#include "ColLoader.h"
#include "ColModel.h"

// PC_Scratch
#include "../app/app.h"

// the plugin's RenderWare ID: Rockstar's vendor ID (0x253F2) and plugin 0xFA
#define rwID_COLLISIONPLUGIN 0x253F2FA

// what RpClumpRegisterPlugin returns
static CClumpModelInfo* gpCollisionModelInfo;
static int32 gPluginOffset;

void* ClumpCollisionConstructor(void* pClump, int32 offset, int32 size)
{
    return pClump;
}

void* ClumpCollisionCopyConstructor(void* pDestClump, void* pSrcClump, int32 offset, int32 size)
{
    return pDestClump;
}

void* ClumpCollisionDestructor(void* pClump, int32 offset, int32 size)
{
    return pClump;
}

static rw::Stream* ClumpCollisionStreamRead(rw::Stream* pStream, int32 len, void* pData, int32 offset, int32 size)
{
    uint8* pBuffer = (uint8*)PC_Scratch;
    pStream->read8(pBuffer, len);

    CColModel* pColModel = new CColModel;

    // a col file's record, or without its tag the first version's model alone
    tColHeader* pHeader = (tColHeader*)pBuffer;
    if (CColLoader::IsColTag(pHeader->tag))
        CColLoader::LoadModel(pHeader->tag, pBuffer + sizeof(tColHeader), pHeader->size - COL_HEADER_SIZE_COUNTED, *pColModel);
    else
        CColLoader::LoadModel(COL_FILE_TAG_COLL, pBuffer, len, *pColModel);

    pColModel->MakeMultipleAlloc();

    gpCollisionModelInfo->SetColModel(pColModel, true);
    gpCollisionModelInfo->SetCollisionWasStreamedWithModel(true);

    return pStream;
}

static rw::Stream* ClumpCollisionStreamWrite(rw::Stream* pStream, int32 len, void* pData, int32 offset, int32 size)
{
    return pStream;
}

static int32 ClumpCollisionStreamGetSize(void* pData, int32 offset, int32 size)
{
    return -1;
}

bool CCollisionPlugin::PluginAttach()
{
    gPluginOffset = rw::Clump::registerPlugin(0, rwID_COLLISIONPLUGIN, ClumpCollisionConstructor, ClumpCollisionDestructor, ClumpCollisionCopyConstructor);

    rw::Clump::registerPluginStream(rwID_COLLISIONPLUGIN, ClumpCollisionStreamRead, ClumpCollisionStreamWrite, ClumpCollisionStreamGetSize);

    return true;
}

void CCollisionPlugin::SetModelInfo(CClumpModelInfo* pModelInfo)
{
    gpCollisionModelInfo = pModelInfo;
}
