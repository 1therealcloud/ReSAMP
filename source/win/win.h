#pragma once


// RsGlobal.ps
typedef struct
{
    void* m_field0;     // the window (HWND)
    void* m_field4;
    rw::bool32 fullScreen;
    rw::V2d lastMousePos;
    void* m_field1c;    // non-null while the mouse is open
    void* m_field20;    // the first pad's SDL_Gamepad
    void* m_field24;    // the second pad's SDL_Gamepad
} psGlobalType;

#define PSGLOBAL(var) (((psGlobalType*)(RsGlobal.ps))->var)

// osw.cpp's, which psInitialize points RsGlobal.ps at
extern psGlobalType PsGlobal;

struct JoyStruct
{
    uint32 wDeviceID;
    bool bJoyAttachedToPort;
    bool bZAxisPresent;
    bool bZRotPresent;
    uint32 wVendorID;
    uint32 wProductID;
};

class CJoySticks
{
public:
    JoyStruct JoyStickNum[2];
    CJoySticks();
    // its body is in osw.cpp
    void ClearJoyInfo(int JoyNumber);
};

// osw.cpp's
extern CJoySticks AllValidWinJoys;
