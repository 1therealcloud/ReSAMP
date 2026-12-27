#pragma once

#include "../Network/NetMessages.h"

typedef void (*CallHandler)(const CNetMessage& call);

struct SCallHandler
{
    uint8 nId;
    CallHandler pHandler;
};

// the handler of T's call is the Apply(const T&) of the file that asks for it
template <class T>
static void RunCall(const CNetMessage& call)
{
    Apply(call.Get<T>());
}

template <class T>
static constexpr SCallHandler HandleCall()
{
    return {T::ID, RunCall<T>};
}

// the server's calls in the order they came. one that puts something in the world waits until its model is loaded, those
// after it wait too, and the game goes on meanwhile: sa-mp stood still while the disk was read, for each of them
class CRpcQueue
{
public:
    static void SetHandler(const SCallHandler& handler);
    static bool HasHandler(uint8 nId);
    // runs it, now or when its turn comes
    static void Add(std::unique_ptr<CNetMessage> pCall);
    // there and then, past the plugins' hook
    static void RunNow(const CNetMessage& call);
    // the sync of a player or vehicle whose call still waits is kept for it: a player that stops or pauses then sends no
    // other. false if it's not to wait, it's taken otherwise
    static bool KeepSync(std::unique_ptr<CNetMessage>& pPacket);
    // once a frame, before what's new is received
    static void Process();
    // all that wait, now: the connection's gone and nothing comes after them
    static void Flush();
    static void Clear();
    static bool IsEmpty();
};
