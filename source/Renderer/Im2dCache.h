#pragma once

#include <vector>

// records the im2d draws of a pass once and replays them while what they show is the same,
// triangles drawn one after another with the same states go out as one draw. without drawing while recording, a
// replay right after batches a pass that's drawn each frame
class CIm2dCache
{
public:
    void BeginRecord(bool bDraw = true);
    void EndRecord();
    void Replay();
    void Invalidate()
    {
        m_bValid = false;
    }
    bool IsValid() const
    {
        return m_bValid;
    }

private:
    struct Batch
    {
        uint32 states[16];
        void* raster;
        int32 primType;
        int32 firstVertex, numVertices;
        int32 firstIndex, numIndices;
    };

    std::vector<uint8> m_vertices;
    std::vector<uint16> m_indices;
    std::vector<Batch> m_batches;
    bool m_bValid = false;

    void Add(int32 primType, void* vertices, int32 numVertices, const uint16* indices, int32 numIndices);

    static void RecordPrimitive(rw::PrimitiveType primType, void* vertices, int32 numVertices);
    static void RecordIndexedPrimitive(rw::PrimitiveType primType, void* vertices, int32 numVertices, void* indices, int32 numIndices);
    static void RecordLine(void* vertices, int32 numVertices, int32 vert1, int32 vert2);
    static void RecordTriangle(void* vertices, int32 numVertices, int32 vert1, int32 vert2, int32 vert3);
};
