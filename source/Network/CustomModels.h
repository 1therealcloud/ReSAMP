// the server's own models, as sa-mp 0.3.DL has them: objects (ids -1000 to -30000) and skins (20001 to 30000), each a
// copy of one of the game's with its own dff and txd. A server only sends them to a client that joined as 0.3.DL. The
// server's ids don't fit the engine's tables, so each model gets one of the engine's ids past the stock ones: "server id"
// and "local id" below. Main thread, apart from the workers in the .cpp
#pragma once

#include "../Core/_types.h"
#include "Transport/NetRecords.h"

#define CUSTOM_MODEL_SKIN 1
#define CUSTOM_MODEL_OBJECT 2
#define CUSTOM_MODEL_FILE_DFF 1
#define CUSTOM_MODEL_FILE_TXD 2
// the question mark sa-mp shows for a model that isn't there
#define MODEL_MISSING_OBJECT 18631

class CCustomModels
{
public:
    // a new connection, joined as 0.3.DL or not: the list starts empty. The models already made stay, a server that has them
    // too only needs their files
    static void Reset(bool bJoinedAsDl, const char* szHost, int iPort);
    // the gamemode restarts: the server sends its list again, and waits to hear that all is there
    static void Restart();
    // the server's messages
    static void AddModel(const NET_MODEL_INFO& info);
    static void SetWorld(uint32 dwWorld);
    static void SetFileUrl(uint8 byteType, uint32 dwCrc, const char* szUrl);
    // byteType 0: the server didn't say which one
    static void RefuseFile(uint8 byteType, uint32 dwCrc);
    static void Finished();
    // a frame while connected: asks for files, takes the finished ones, tells the server when all are there
    static void Process();
    // the player waits for models: before the class selection as in sa-mp, and in the world until they're there
    static bool IsWaiting();
    static void Shutdown();

    // the model for an object of the server's id, loaded: its own, or the question mark. A stock id comes back as it is
    static int32 GetObjectModel(int32 iServerId);
    // the custom skin when the server gave one that's here, else iSkin
    static int32 GetSkin(int32 iSkin, int32 iCustomSkin);
    // for the server's id: the local one, -1 when it isn't here (yet)
    static int32 GetLocalId(int32 iServerId);
    // joined as 0.3.DL, a custom id means something then
    static bool IsActive();
    // in the server's list, here or not
    static bool IsListed(int32 iServerId);
    // a stock id, or a custom one whose model is here
    static bool IsHere(int32 iServerId)
    {
        return IsCustomId(iServerId) ? GetLocalId(iServerId) != -1 : iServerId >= 0 && iServerId < 20000;
    }
    // for one of the engine's: the server's. A stock id comes back as it is
    static int32 GetServerId(int32 iModel);
    static bool IsCustomId(int32 iServerId)
    {
        return iServerId < 0 ? iServerId <= -1000 && iServerId >= -30000 : iServerId > 20000 && iServerId <= 30000;
    }
    // the texture slot for a textdraw's "mdl-1000" dictionary, loaded, -1 without
    static int32 GetTxdSlot(const char* szDictionary);
};
