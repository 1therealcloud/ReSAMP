// Main.cpp's functions and globals that other units use. Android declares these where it calls them; this is their
// home, with PC's signatures (Main.cpp's definitions).
#pragma once

#include "dma.h"

extern "C" uint8 g_bUsingAnimViewer;
extern char version_name[64];

bool DoRWStuffStartOfFrame(int16 TopRed, int16 TopGreen, int16 TopBlue, int16 BottomRed, int16 BottomGreen, int16 BottomBlue, int16 alpha);
void DoRWStuffEndOfFrame();
void LoadingScreen(const char* pMsg, const char* pMsg2, const char* pSplashName);
void RenderScene();
void InitialiseGame();
