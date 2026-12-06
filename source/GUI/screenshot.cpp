#include "screenshot.h"

#include "../RwStuff/setup.h"
#include "../platform/platform.h"
#include "../skeleton/platform.h"
#include "../skeleton/skeleton.h"
#include "../win/osw.h"
#include "../win/win.h"
#include "chatwindow.h"
#include "clientconfig.h"

#include <SDL3/SDL.h>
#include <stb/stb_image_write.h>

#include <stdio.h>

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

// deviation: sa-mp saves the front buffer's client area through D3DXSaveSurfaceToFile, here stb writes the frame
// being presented (psGrabScreen reads it back)
static bool SaveClientArea(const char* path)
{
    rw::Image* pImage = psGrabScreen(Scene.camera);
    if (!pImage)
        return false;
    bool bSaved = false;
    FILE* file = PlatFOpen(path, "wb");
    if (file)
    {
        bSaved = stbi_write_png_to_func(WriteToFile, file, pImage->width, pImage->height, 4, pImage->pixels, pImage->stride) != 0;
        fclose(file);
    }
    pImage->destroy();
    return bSaved;
}

void ClientProcessScreenshot()
{
    if (!s_bRequested)
        return;
    s_bRequested = false;
    char path[PLAT_MAX_PATH];
    int index = FindScreenshotFilename(path, sizeof(path));
    if (!pChatWindow)
        return;
    if (SaveClientArea(path))
        pChatWindow->AddInfoMessage("Screenshot Taken - sa-mp-%03i.png", index);
    else
        pChatWindow->AddDebugMessage("Unable to save screenshot.");
}
