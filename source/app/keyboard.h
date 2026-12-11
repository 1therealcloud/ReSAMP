// the keyboard's and the mouse buttons' state by windows virtual-key code (what the gui and sa-mp's code test)
#pragma once

#include <stdint.h>

// GetAsyncKeyState's: 0x8000 while down, bit 0 if it went down since the last call for this key
int16_t AsyncKeyState(int vk);
// the event loop keeps AsyncKeyState's pressed bits
void NoteKeyPressed(int vk);
// keys and mouse buttons read as up in AsyncKeyState while the imgui menu has them
void SetInputBlocked(bool keys, bool mouseButtons);
// the virtual-key code of an sdl scancode, 0 if none
int ScancodeToVirtualKey(int scancode);
// whether the scancode is one windows flags as extended (lParam bit 24)
bool IsExtendedScancode(int scancode);

// the virtual-key codes, where windows.h doesn't give them
#if !defined(_WIN32)
#include "../platform/vkcodes.h"
#endif
