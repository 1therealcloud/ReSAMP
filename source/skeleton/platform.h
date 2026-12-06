// Partial: declarations are added as decompiled units need them.
#pragma once

// RenderWare's skeleton declares its platform layer (defined in Game/win/osw.cpp) in a platform.h, as Android's does;
// that this game has one by that name is unconfirmed

uint32 psTimer();
rw::Image* psGrabScreen(rw::Camera* camera);
void psMouseSetVisibility(rw::bool32 visible);
rw::bool32 psSelectDevice();
rw::bool32 psInstallFileSystem();
rw::bool32 psNativeTextureSupport();
rw::MemoryFunctions* psGetMemoryFunctions();
rw::bool32 psInitialize();
void psTerminate();
void psErrorMessage(const char* message);
void psWarningMessage(const char* message);
char psPathGetSeparator();
void psCameraShowRaster(rw::Camera* camera);
rw::bool32 psCameraBeginUpdate(rw::Camera* pCamera);
rw::bool32 psAlwaysOnTop(rw::bool32 alwaysOnTop);
void psPathnameDestroy(char* buffer);
char* psPathnameCreate(const char* srcBuffer);
// PC only: the names are the asm's labels
void psWindowSetText(const char* text);
void psMouseSetPos(rw::V2d* pos);
