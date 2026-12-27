#pragma once

#include "NetMessages.h"

#include <PacketPriority.h>

// the connection, on a thread of its own: it sends what the game puts in its queue, reads what comes and puts it in
// another, in the order it came. The game takes from that at the frame's start and never waits for the server

enum
{
    NETHOOK_OUTGOING_RPC,
    NETHOOK_OUTGOING_PACKET,
    NETHOOK_INCOMING_RPC,
    NETHOOK_INCOMING_PACKET,
    NUM_NETHOOKS
};

struct tNetHookData
{
    // what's sent or received: the handler may write it or point it elsewhere
    RakNet::BitStream* pBitStream;
    // the rpc's, or the packet's first byte
    int id;
    PacketPriority priority;
    PacketReliability reliability;
    char orderingChannel;
    bool bShiftTimestamp;
};

// false drops it
typedef bool (*NetHookHandler)(int type, tNetHookData* pData);

class CNetClient
{
public:
    // szPassword in the server's charset
    static void Start(const char* szPassword);
    static void Stop();
    // for the next Connect
    static void SetPassword(const char* szPassword);

    // the thread looks the host up and connects, the answer comes as a message
    static void Connect(const char* szHost, uint16 nPort);
    // tells the server for up to nMs, then nothing that came before is received any more
    static void Disconnect(uint32 nMs);
    static bool IsConnected();
    static bool GetStatistics(RakNetStatisticsStruct& statistics);

    // the next one that came, null for none. a packet has passed the hook, a call passes it when its turn comes
    static std::unique_ptr<CNetMessage> Receive();
    // false if the hook drops the call, which it may change
    static bool PassHook(std::unique_ptr<CNetMessage>& pCall);

    // false if there's nobody to send it to, or the hook drops it
    static bool SendPacket(RakNet::BitStream& bs, PacketPriority priority, PacketReliability reliability, char nChannel);
    static bool SendCall(uint8 nId, RakNet::BitStream& bs, PacketPriority priority, PacketReliability reliability, char nChannel, bool bShiftTimestamp = false);

    // the scripts' raknet hooks (sampfuncs'), on the game's thread: what goes out and what comes in, rpcs and packets,
    // passes the handler first. Sends made while the handler runs aren't hooked again
    static void SetHook(NetHookHandler handler);
    // as if the server sent it, it comes out of the next Receive
    static void EmulatePacket(RakNet::BitStream& bs);
};
