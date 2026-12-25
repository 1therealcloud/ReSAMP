#include "Im2dCache.h"

#include <mutex>

#include <string.h>

typedef rw::RWDEVICE::Im2DVertex Im2dVertex;

static const int32 s_aStates[] = {
    rw::TEXTUREADDRESSU, rw::TEXTUREADDRESSV, rw::TEXTUREFILTER, rw::VERTEXALPHA, rw::SRCBLEND,      rw::DESTBLEND,    rw::ZTESTENABLE,
    rw::ZWRITEENABLE,    rw::FOGENABLE,       rw::FOGCOLOR,      rw::CULLMODE,    rw::ALPHATESTFUNC, rw::ALPHATESTREF, rw::STENCILENABLE,
};
static const int32 NUM_STATES = sizeof(s_aStates) / sizeof(s_aStates[0]);
static_assert(NUM_STATES <= 16, "CIm2dCache::Batch::states");

// the thread's: a part's draws are recorded while the main thread draws its own
static thread_local CIm2dCache* s_pRecording;
static thread_local bool s_bDraw;
static rw::Device s_device;
static std::mutex s_hookMutex;

static bool IsTriangles(int32 primType)
{
    return primType == rw::PRIMTYPETRILIST || primType == rw::PRIMTYPETRISTRIP || primType == rw::PRIMTYPETRIFAN;
}

void CIm2dCache::BeginRecord(bool bDraw)
{
    s_bDraw = bDraw;
    m_vertices.clear();
    m_indices.clear();
    m_batches.clear();
    m_bValid = false;
    s_pRecording = this;

    // they stay, and draw where the thread isn't recording
    std::lock_guard<std::mutex> lock(s_hookMutex);
    if (rw::engine->device.im2DRenderPrimitive == RecordPrimitive)
        return;
    s_device = rw::engine->device;
    rw::engine->device.im2DRenderPrimitive = RecordPrimitive;
    rw::engine->device.im2DRenderIndexedPrimitive = RecordIndexedPrimitive;
    rw::engine->device.im2DRenderLine = RecordLine;
    rw::engine->device.im2DRenderTriangle = RecordTriangle;
}

void CIm2dCache::EndRecord()
{
    s_pRecording = nullptr;
    m_bValid = true;
}

void CIm2dCache::Replay()
{
    if (m_batches.empty())
        return;
    // the states the pass left behind stay
    uint32 aSaved[NUM_STATES];
    for (int32 i = 0; i < NUM_STATES; i++)
        aSaved[i] = rw::GetRenderState(s_aStates[i]);
    void* pSavedRaster = rw::GetRenderStatePtr(rw::TEXTURERASTER);

    uint32 aCurrent[NUM_STATES];
    void* pCurrentRaster = nullptr;
    for (size_t b = 0; b < m_batches.size(); b++)
    {
        const Batch& batch = m_batches[b];
        for (int32 i = 0; i < NUM_STATES; i++)
        {
            if (b == 0 || aCurrent[i] != batch.states[i])
                rw::SetRenderState(s_aStates[i], batch.states[i]);
            aCurrent[i] = batch.states[i];
        }
        if (b == 0 || pCurrentRaster != batch.raster)
            rw::SetRenderStatePtr(rw::TEXTURERASTER, batch.raster);
        pCurrentRaster = batch.raster;

        void* pVertices = &m_vertices[batch.firstVertex * sizeof(Im2dVertex)];
        if (batch.numIndices)
            rw::im2d::RenderIndexedPrimitive((rw::PrimitiveType)batch.primType, pVertices, batch.numVertices, &m_indices[batch.firstIndex], batch.numIndices);
        else
            rw::im2d::RenderPrimitive((rw::PrimitiveType)batch.primType, pVertices, batch.numVertices);
    }

    for (int32 i = 0; i < NUM_STATES; i++)
    {
        if (aCurrent[i] != aSaved[i])
            rw::SetRenderState(s_aStates[i], aSaved[i]);
    }
    if (pCurrentRaster != pSavedRaster)
        rw::SetRenderStatePtr(rw::TEXTURERASTER, pSavedRaster);
}

void CIm2dCache::Add(int32 primType, void* vertices, int32 numVertices, const uint16* indices, int32 numIndices)
{
    if (numVertices <= 0)
        return;

    uint32 aStates[NUM_STATES];
    for (int32 i = 0; i < NUM_STATES; i++)
        aStates[i] = rw::GetRenderState(s_aStates[i]);
    void* pRaster = rw::GetRenderStatePtr(rw::TEXTURERASTER);

    int32 count = indices ? numIndices : numVertices;
    bool bTriangles = IsTriangles(primType);

    Batch* pBatch = m_batches.empty() ? nullptr : &m_batches.back();
    bool bMerge = bTriangles && pBatch && pBatch->primType == rw::PRIMTYPETRILIST && pBatch->raster == pRaster && memcmp(pBatch->states, aStates, sizeof(aStates)) == 0 &&
                  pBatch->numVertices + numVertices <= 0xffff;
    if (!bMerge)
    {
        Batch batch;
        memset(&batch, 0, sizeof(batch));
        memcpy(batch.states, aStates, sizeof(aStates));
        batch.raster = pRaster;
        batch.primType = bTriangles ? rw::PRIMTYPETRILIST : primType;
        batch.firstVertex = (int32)(m_vertices.size() / sizeof(Im2dVertex));
        batch.firstIndex = (int32)m_indices.size();
        m_batches.push_back(batch);
        pBatch = &m_batches.back();
    }

    int32 base = pBatch->numVertices;
    const uint8* pSrc = (const uint8*)vertices;
    m_vertices.insert(m_vertices.end(), pSrc, pSrc + numVertices * sizeof(Im2dVertex));
    pBatch->numVertices += numVertices;

    if (!bTriangles)
    {
        // lines and points as they came
        if (indices)
            m_indices.insert(m_indices.end(), indices, indices + numIndices);
        pBatch->numIndices = indices ? numIndices : 0;
        return;
    }

    // triangles become an indexed list
    for (int32 i = 0; i + 2 < count;)
    {
        int32 a, b, c;
        if (primType == rw::PRIMTYPETRILIST)
        {
            a = i, b = i + 1, c = i + 2;
            i += 3;
        }
        else if (primType == rw::PRIMTYPETRISTRIP)
        {
            if (i & 1)
                a = i + 1, b = i, c = i + 2;
            else
                a = i, b = i + 1, c = i + 2;
            i++;
        }
        else
        {
            a = 0, b = i + 1, c = i + 2;
            i++;
        }
        if (indices)
            a = indices[a], b = indices[b], c = indices[c];
        m_indices.push_back((uint16)(base + a));
        m_indices.push_back((uint16)(base + b));
        m_indices.push_back((uint16)(base + c));
        pBatch->numIndices += 3;
    }
}

void CIm2dCache::RecordPrimitive(rw::PrimitiveType primType, void* vertices, int32 numVertices)
{
    if (s_pRecording)
        s_pRecording->Add(primType, vertices, numVertices, nullptr, 0);
    if (!s_pRecording || s_bDraw)
        s_device.im2DRenderPrimitive(primType, vertices, numVertices);
}

void CIm2dCache::RecordIndexedPrimitive(rw::PrimitiveType primType, void* vertices, int32 numVertices, void* indices, int32 numIndices)
{
    if (s_pRecording)
        s_pRecording->Add(primType, vertices, numVertices, (const uint16*)indices, numIndices);
    if (!s_pRecording || s_bDraw)
        s_device.im2DRenderIndexedPrimitive(primType, vertices, numVertices, indices, numIndices);
}

void CIm2dCache::RecordLine(void* vertices, int32 numVertices, int32 vert1, int32 vert2)
{
    if (s_pRecording)
    {
        Im2dVertex* pVertices = (Im2dVertex*)vertices;
        Im2dVertex line[2] = {pVertices[vert1], pVertices[vert2]};
        s_pRecording->Add(rw::PRIMTYPELINELIST, line, 2, nullptr, 0);
    }
    if (!s_pRecording || s_bDraw)
        s_device.im2DRenderLine(vertices, numVertices, vert1, vert2);
}

void CIm2dCache::RecordTriangle(void* vertices, int32 numVertices, int32 vert1, int32 vert2, int32 vert3)
{
    if (s_pRecording)
    {
        Im2dVertex* pVertices = (Im2dVertex*)vertices;
        Im2dVertex triangle[3] = {pVertices[vert1], pVertices[vert2], pVertices[vert3]};
        s_pRecording->Add(rw::PRIMTYPETRILIST, triangle, 3, nullptr, 0);
    }
    if (!s_pRecording || s_bDraw)
        s_device.im2DRenderTriangle(vertices, numVertices, vert1, vert2, vert3);
}
