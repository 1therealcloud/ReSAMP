#pragma once

#include "../../Core/Maths/Vector.h"
#include "../../Core/_types.h"

// what the low level renderer needs of the world. it never asks the game itself, the game fills this in once a frame
// after the world is processed (UpdateRenderEnv)
struct SRenderEnv
{
    // with the sun's glare and the lightning in
    rw::RGBAf ambient;
    rw::RGBAf ambientObjects; // the peds', cars' and objects'
    rw::RGBAf directional;
    rw::RGBAf ambientAdded; // what the brightness setting adds to the objects' ambient
    CVector vecToSun;

    uint16 skyTop[3];
    uint16 skyBottom[3]; // the fog's too

    CVector windDir;
    float wind;
    float wetRoads;

    bool bInterior;
};

inline SRenderEnv g_renderEnv;
