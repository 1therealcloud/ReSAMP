#include "screenshot.h"

#include "../platform/platform.h"
#include "../skeleton/skeleton.h"
#include "../win/osw.h"
#include "../win/win.h"
#include "chatwindow.h"
#include "clientconfig.h"

#include <SDL3/SDL.h>
#include <d3d9.h>
#include <stb/stb_image_write.h>

#include <stdio.h>
#include <vector>

static bool s_bRequested;

void ClientRequestScreenshot()
{
    s_bRequested = true;
}

// sa-mp's ClientFindScreenshotFilename: the first free screens\sa-mp-NNN.png, the last name when all are taken
static int FindScreenshotFilename(char* path, size_t size)
{
    int index;
    for (index = 0; index < 1000; index++)
    {
        snprintf(path, size, "%s\\screens\\sa-mp-%03i.png", ClientGetDataDirectory(), index);
        if (!PlatPathExists(path))
            break;
    }
    return index;
}

static void WriteToFile(void* context, void* data, int size)
{
    fwrite(data, 1, size, (FILE*)context);
}

// deviation: sa-mp saves through D3DXSaveSurfaceToFile, here stb writes the png; the surface is released
static bool SaveClientArea(const char* path)
{
    IDirect3DDevice9* device = (IDirect3DDevice9*)RwD3D9GetCurrentD3DDevice();
    int width = GetSystemMetrics(SM_CXSCREEN), height = GetSystemMetrics(SM_CYSCREEN);
    IDirect3DSurface9* surface = nullptr;
    if (FAILED(device->CreateOffscreenPlainSurface(width, height, D3DFMT_A8R8G8B8, D3DPOOL_SCRATCH, &surface, nullptr)))
        return false;
    bool bSaved = false;
    if (SUCCEEDED(device->GetFrontBufferData(0, surface)))
    {
        // the client area in screen space, clipped to the captured screen
        int x = 0, y = 0, clientWidth = 0, clientHeight = 0;
        SDL_GetWindowPosition(OswGetWindow(), &x, &y);
        SDL_GetWindowSizeInPixels(OswGetWindow(), &clientWidth, &clientHeight);
        RECT rect = {x, y, x + clientWidth, y + clientHeight};
        RECT screen = {0, 0, width, height};
        D3DLOCKED_RECT locked;
        if (IntersectRect(&rect, &rect, &screen) && SUCCEEDED(surface->LockRect(&locked, &rect, D3DLOCK_READONLY)))
        {
            int w = rect.right - rect.left, h = rect.bottom - rect.top;
            std::vector<unsigned char> pixels(w * h * 4);
            for (int y = 0; y < h; y++)
            {
                const unsigned char* src = (const unsigned char*)locked.pBits + y * locked.Pitch;
                unsigned char* dst = &pixels[y * w * 4];
                for (int x = 0; x < w; x++, src += 4, dst += 4)
                {
                    dst[0] = src[2];
                    dst[1] = src[1];
                    dst[2] = src[0];
                    dst[3] = 255;
                }
            }
            surface->UnlockRect();
            FILE* file = fopen(path, "wb");
            if (file)
            {
                bSaved = stbi_write_png_to_func(WriteToFile, file, w, h, 4, pixels.data(), w * 4) != 0;
                fclose(file);
            }
        }
    }
    surface->Release();
    return bSaved;
}

void ClientProcessScreenshot()
{
    if (!s_bRequested)
        return;
    s_bRequested = false;
    char path[MAX_PATH];
    int index = FindScreenshotFilename(path, sizeof(path));
    if (!pChatWindow)
        return;
    if (SaveClientArea(path))
        pChatWindow->AddInfoMessage("Screenshot Taken - sa-mp-%03i.png", index);
    else
        pChatWindow->AddDebugMessage("Unable to save screenshot.");
}
