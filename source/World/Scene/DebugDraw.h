#pragma once

// the console's dbg_draw_ variables: what the game knows of the world, as lines in it. A release build has none
class CDebugDraw
{
public:
    static void Render();
};
