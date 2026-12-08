#include "ClumpLoad.h"

#include "MemoryMgr.h"

// RenderWare's own, from world/baclump.h, which isn't among the SDK's public headers
typedef struct rpGeometryList rpGeometryList;

struct rpGeometryList
{
    rw::Geometry** geometries;
    int32 numGeoms;
};

// the clump's struct chunk (RpClumpChunkInfo in renderware)
struct RpClumpChunkInfo
{
    int32 numAtomics;
    int32 numLights;
    int32 numCameras;
};

typedef struct rpAtomicBinary304 _rpAtomicBinary304;

struct rpAtomicBinary304
{
    int32 frameIndex; // 0x0
    int32 geomIndex;  // 0x4
    int32 flags;      // 0x8
    int32 unused;     // 0xc
};

// defined last to first of the original's .bss (c87ae8-c87b07), as the precompiled header lays out the last defined first
static rpGeometryList gGeomList;
static int32 streamPosition;
static rw::FrameList_ gFrameList;
static RpClumpChunkInfo gClumpInfo;
static int32 numberGeometrys = -1;

// _rwFrameListDeinitialize's
static void FrameListDeinitialize(rw::FrameList_* fl)
{
    rwFree(fl->frames);
    fl->frames = NULL;
}

static rpGeometryList* GeometryListStreamRead2(rw::Stream* pStream, rpGeometryList* geomList)
{
    int32 i;
    uint32 version;

    for (i = numberGeometrys; i < geomList->numGeoms; i++)
    {
        if (!rw::findChunk(pStream, rw::ID_GEOMETRY, NULL, &version))
        {
            return NULL;
        }

        if (!(geomList->geometries[i] = rw::Geometry::streamRead(pStream)))
        {
            return NULL;
        }
    }

    return geomList;
}

static rw::Atomic* ClumpAtomicGtaStreamRead(rw::Stream* pStream, rw::FrameList_* fl, rpGeometryList* gl)
{
    uint32 size;
    uint32 version;
    rw::Atomic* pAtomic;

    if (!rw::findChunk(pStream, rw::ID_STRUCT, &size, &version))
    {
        return NULL;
    }

    {
        _rpAtomicBinary304 a304;
        rw::Geometry* geom;

        if (size != pStream->read8(&a304, size))
        {
            return NULL;
        }

        pAtomic = rw::Atomic::create();
        if (!pAtomic)
        {
            return NULL;
        }

        pAtomic->setFlags(a304.flags);

        if (fl->numFrames)
        {
            pAtomic->setFrame(fl->frames[a304.frameIndex]);
        }

        if (gl->numGeoms)
        {
            pAtomic->setGeometry(gl->geometries[a304.geomIndex], 0);
        }
        else
        {
            if (!rw::findChunk(pStream, rw::ID_GEOMETRY, NULL, &version))
            {
                pAtomic->destroy();
                return NULL;
            }

            geom = rw::Geometry::streamRead(pStream);
            if (!geom)
            {
                pAtomic->destroy();
                return NULL;
            }

            pAtomic->setGeometry(geom, 0);

            geom->destroy();
        }

        return pAtomic;
    }
}

static rpGeometryList* GeometryListDeinitialize(rpGeometryList* geomList)
{
    if (geomList->numGeoms)
    {
        int32 i;

        for (i = 0; i < geomList->numGeoms; i++)
        {
            if (geomList->geometries[i])
            {
                geomList->geometries[i]->destroy();
            }
        }

        CMemoryMgr::Free(geomList->geometries);
    }

    geomList->numGeoms = 0;

    return geomList;
}

rw::Clump* RpClumpGtaStreamRead2(rw::Stream* pStream)
{
    uint32 version;
    int i;
    rw::Clump* pClump;
    rw::Atomic* pAtomic;

    pClump = rw::Clump::create();
    if (!pClump)
    {
        return NULL;
    }

    pStream->seek(streamPosition - pStream->tell());

    if (!GeometryListStreamRead2(pStream, &gGeomList))
    {
        GeometryListDeinitialize(&gGeomList);
        FrameListDeinitialize(&gFrameList);
        pClump->destroy();
        return NULL;
    }

    pClump->setFrame(gFrameList.frames[0]);

    for (i = 0; i < gClumpInfo.numAtomics; i++)
    {
        if (!rw::findChunk(pStream, rw::ID_ATOMIC, NULL, &version))
        {
            GeometryListDeinitialize(&gGeomList);
            FrameListDeinitialize(&gFrameList);
            pClump->destroy();
            return NULL;
        }

        pAtomic = ClumpAtomicGtaStreamRead(pStream, &gFrameList, &gGeomList);
        if (!pAtomic)
        {
            GeometryListDeinitialize(&gGeomList);
            FrameListDeinitialize(&gFrameList);
            pClump->destroy();
            return NULL;
        }

        pClump->addAtomic(pAtomic);
    }

    GeometryListDeinitialize(&gGeomList);
    FrameListDeinitialize(&gFrameList);

    return pClump;
}

void RpClumpGtaCancelStream()
{
    GeometryListDeinitialize(&gGeomList);
    FrameListDeinitialize(&gFrameList);
    gFrameList.numFrames = 0;
}
