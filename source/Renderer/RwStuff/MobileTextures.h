#pragma once

#include "../../Core/_types.h"

// the textures of the mobile game's files (texdb\<name>\<name>.txt with its .toc and .dat): the whole game's by their names, its
// images have no txds. A txd that isn't there is empty and takes from here what's looked for in it
class CMobileTextures
{
public:
    static void Initialise();            // after the renderer, it chooses the files
    static void Shutdown();
    static bool IsActive();            // the game has them

    // pName as a txd's file would have it: some names are several textures, told apart by their txds. bInterface: the
    // menu's, hud's and the like are looked for first, else the world's
    static rw::Texture* Load(const char* pName, const char* pTxdName, bool bInterface);
    static rw::Texture* Load(uint32 nameKey);                          // by the upper case name's key
    static rw::Texture* LoadControl(const char* pName);                // the touch controls' picture, other textures have their names too
    static rw::Texture* LoadMenuTexture(const char* pName);            // the pause menu's
    static const char* GetTxdTexture(const char* pTxdName, char* pBuffer,
                                     size_t size);                         // of a txd that's asked for its only texture (a radar tile, a vehicle's paint job), NULL for the others
    static void ForAllTxds(void (*pAdd)(const char* pTxdName));            // those, no image or .ide names them
    static rw::Texture* LoadClothes(uint32 txdKey, const char* pName);            // player.img's: by its txd's name, the first one without a name

    static uint32 TakeLoadedSize();            // bytes the thread's textures took since it last asked
};
