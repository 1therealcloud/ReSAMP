// Partial: declarations are added as decompiled units need them.
#pragma once

// for gtaTranslateShiftKey's RsKeyCodes
#include "../skeleton/skeleton.h"

// PC only, not in Android's source: the name is the asm's label at 0x746070
bool isForegroundWindow();

// PC only, not in Android: the names are the asm's labels
class CGamma
{
public:
    int32 m_field0; // 0x0: whether the device can do it
    float m_field4; // 0x4
    float m_field8; // 0x8: the last gamma set
    float m_fieldc; // 0xc: the last gamma asked for
    // nothing in it, but gamma's initialiser (855fc0) hands atexit a bare ret (856c80), which only a destructor gives
    CGamma();
    ~CGamma();
    void init();
    void setGamma(float fGamma, bool bApply);
};
extern CGamma gamma;

// osw.cpp's globals that other units read (PsGlobal and AllValidWinJoys are in win.h, with their types)
extern bool8 bGammaSaved; // whether savedGamma holds the ramp in use before the game changed it
// libGTASA's int PC_Scratch[16384]; PC's is 16384 bytes (osw.cpp)
extern int32 PC_Scratch[4096];
extern "C" struct _D3DGAMMARAMP savedGamma; // a D3DGAMMARAMP (d3d9types.h)
extern uint32 gGameState;                   // GameState.h's values

// osw.cpp's functions that other units call. PC only, not in Android's source: the names are the asm's labels.
// DirectInput's types aren't needed here: an HRESULT is a long
char* InitUserDirectories();
// it only jumps to RwEngineGetNumVideoModes
RwInt32 j__RwEngineGetNumVideoModes();
extern "C" char** GetVideoModeStringArray_();
extern "C" void CSettings__SetCurrentVideoMode(RwInt32 Mode);
RwUInt8 isCurrentModeFullscreen();
bool IsForeground();
// sa-mp: windowed mode (alt+enter)
RwBool IsWindowedMode();
void ToggleWindowedMode();
RwBool IsMouseOutsideGameWindow();
// audio keeps playing: focused, or windowed in the background
bool IsAudioForeground();
// pumps the window's messages
void MessageLoop();
// deviation: the mouse and pads are sdl's underneath, the names are the original's
// directinput's DIMOUSESTATE2 layout: movement since the last read, the wheel in WHEEL_DELTA units, buttons' bytes
struct MouseState
{
    long lX;
    long lY;
    long lZ;
    unsigned char rgbButtons[8];
};
long DInput_InitMouseDevice(bool exclusive); // 0 on success
int CapturePad(unsigned int padID);
long DInput8_GetMouseState(MouseState* state); // 0 on success
void DIReleaseMouse();
// the pads' button count, as directinput's capabilities gave it
int OswPadButtonCount();
// the sdl window
struct SDL_Window* OswGetWindow();
// the cursor to a point of the client area (the game's SetCursorPos)
void OswWarpMouse(float x, float y);
// lets go of the held cursor (ClipCursor(NULL))
void OswReleaseMouse();
char* getDvdGamePath();
extern "C" void gtaTranslateShiftKey(RsKeyCodes* ck, int down);
