#include "CollisionPlugin.h"

#include "../Core/MemoryMgr.h"
#include "../Vehicles/HandlingMgr.h"
#include "ColLoader.h"

#include <vector>

// the plugin's RenderWare ID: Rockstar's vendor ID (0x253F2) and plugin 0xFA
#define rwID_COLLISIONPLUGIN 0x253F2FA
// where sa-mp 0.3.DL has a server's object models bring their own, a col3 record of at most 256 kb. It leaves the one
// above alone in them, and most have one that's empty
#define rwID_SERVERCOLLISIONPLUGIN 0x253F2FF
#define SERVER_COLLISION_MAX_SIZE 0x40000

#define COL_PLUGIN_MIN_BUFFER 16384

static thread_local std::optional<CColModel>* s_pCollision;
static thread_local bool s_bServerModel;            // whose collision goes there
static int32 gPluginOffset;
static int32 gServerPluginOffset;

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
    // only a vehicle's is taken
    if (!s_pCollision || s_bServerModel)
    {
        pStream->seek(len);
        return pStream;
    }

    // as big as the data, the original's buffer was 16 kb and bigger collision ran past it
    std::vector<uint8> buffer(len > COL_PLUGIN_MIN_BUFFER ? len : COL_PLUGIN_MIN_BUFFER);
    uint8* pBuffer = buffer.data();
    pStream->read8(pBuffer, len);

    CColModel& colModel = s_pCollision->emplace();

    // a col file's record, or without its tag the first version's model alone
    tColHeader* pHeader = (tColHeader*)pBuffer;
    if (CColLoader::IsColTag(pHeader->tag))
        CColLoader::LoadModel(pHeader->tag, pBuffer + sizeof(tColHeader), pHeader->size - COL_HEADER_SIZE_COUNTED, colModel);
    else
        CColLoader::LoadModel(COL_FILE_TAG_COLL, pBuffer, len, colModel);

    colModel.MakeMultipleAlloc();

    return pStream;
}

static rw::Stream* ServerCollisionStreamRead(rw::Stream* pStream, int32 len, void* pData, int32 offset, int32 size)
{
    if (!s_pCollision || !s_bServerModel || len < (int32)sizeof(tColHeader) || len > SERVER_COLLISION_MAX_SIZE)
    {
        pStream->seek(len);
        return pStream;
    }

    std::vector<uint8> buffer(len);
    pStream->read8(buffer.data(), len);
    // CheckCustomDff went through the record
    tColHeader* pHeader = (tColHeader*)buffer.data();
    if (pHeader->tag != COL_FILE_TAG_COL3 || pHeader->size < COL_HEADER_SIZE_COUNTED || pHeader->size - COL_HEADER_SIZE_COUNTED > len - (int32)sizeof(tColHeader))
        return pStream;

    CColModel& colModel = s_pCollision->emplace();
    CColLoader::LoadModel(pHeader->tag, buffer.data() + sizeof(tColHeader), pHeader->size - COL_HEADER_SIZE_COUNTED, colModel);
    colModel.MakeMultipleAlloc();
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

    gServerPluginOffset = rw::Clump::registerPlugin(0, rwID_SERVERCOLLISIONPLUGIN, ClumpCollisionConstructor, ClumpCollisionDestructor, ClumpCollisionCopyConstructor);

    rw::Clump::registerPluginStream(rwID_SERVERCOLLISIONPLUGIN, ServerCollisionStreamRead, ClumpCollisionStreamWrite, ClumpCollisionStreamGetSize);

    return true;
}

void CCollisionPlugin::ReadInto(std::optional<CColModel>* pCollision, bool bServerModel)
{
    s_pCollision = pCollision;
    s_bServerModel = bServerModel;
}
