#pragma once

#include "../../Collision/ColLoader.h"
#include "../../Collision/ColModel.h"
#include "../../Core/_types.h"

#include <atomic>
#include <optional>

#include <vector>

// a model, a txd or a slot's collision between the disk and the game: read from its bytes on any thread, it touches nothing
// of the game's. The game puts it in where it belongs, or discards it
struct SStreamedFile
{
    enum eKind
    {
        ATOMIC,
        CLUMP,
        // clumps put together in one (CClumpModelInfo::GetHasComplexHierarchy)
        HIERARCHY,
        TXD,
        COL
    };

    // the bytes stay where they are until it's read
    eKind kind;
    uint8* pData;
    uint32 nSize;
    // where a model's textures are, and whether the vehicles' common ones come first
    rw::TexDictionary* pTextures;
    bool bVehicleTextures;

    // what's read. false if it couldn't be
    bool bRead;
    rw::Clump* pClump;
    // a vehicle's, it's in the same file
    std::optional<CColModel> collision;
    rw::TexDictionary* pTxd;
    std::vector<SColRecord> aCols;

    void Read();
    void Discard();

private:
    friend class CStreamingThread;
    std::atomic<bool> m_bDone;
};

// reads the streaming's files in the order they're given
class CStreamingThread
{
public:
    static void Start();
    // reads what it was given first
    static void Stop();

    // there and then without the thread
    static void Give(SStreamedFile& file);
    static bool IsDone(const SStreamedFile& file)
    {
        return file.m_bDone.load(std::memory_order_acquire);
    }
    static void Wait(const SStreamedFile& file);
    // but gives up at that time of SDL_GetTicksNS: false then
    static bool WaitFor(const SStreamedFile& file, uint64 nUntilNs);
    // the thread's
    static void SetDone(SStreamedFile& file);
};
