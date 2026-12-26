#pragma once

#include "../Core/_types.h"

struct Packet;
struct RPCParameters;

// the server's calls in the order they came. one that puts something in the world waits until its model is loaded, those
// after it wait too, and the game goes on meanwhile: sa-mp stood still while the disk was read, for each of them
class CRpcQueue
{
public:
    // runs it, now or when its turn comes
    static void Add(int nId, RPCParameters* pParams);
    // the sync of a player or vehicle whose call still waits is kept for it: a player that stops or pauses then sends no
    // other. false if it's not to wait
    static bool KeepSync(const Packet* pPacket);
    // once a frame, before what's new is received
    static void Process();
    // all that wait, now: the connection's gone and nothing comes after them
    static void Flush();
    static void Clear();
    static bool IsEmpty();
};
