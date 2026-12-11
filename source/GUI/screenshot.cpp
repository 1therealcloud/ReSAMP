#include "screenshot.h"

#include "../RwStuff/setup.h"
#include "../app/app.h"
#include "../platform/platform.h"
#include "../skeleton/platform.h"
#include "../skeleton/skeleton.h"
#include "chatwindow.h"
#include "clientconfig.h"

#include <SDL3/SDL.h>
#include <deque>
#include <mutex>
#include <stb/stb_image_write.h>
#include <thread>

#include <stdio.h>
#include <string.h>
#include <string>
#include <vector>

#define MAX_SCREENSHOTS 1000

namespace
{
struct Screenshot
{
    std::string path;
    int index;
    int32 width;
    int32 height;
    std::vector<uint8> pixels;
};

struct SavedScreenshot
{
    int index;
    bool saved;
};

// the writer joins on exit, a screenshot being written isn't cut off
struct ScreenshotWriter
{
    std::thread thread;
    ~ScreenshotWriter()
    {
        if (thread.joinable())
            thread.join();
    }
};

bool s_bRequested;
// names below it are taken or being written
int s_nFirstFree;
std::mutex s_mutex;
std::deque<Screenshot> s_pending;
std::vector<SavedScreenshot> s_saved;
bool s_bWriting;
ScreenshotWriter s_writer;
} // namespace

void ClientRequestScreenshot()
{
    s_bRequested = true;
}

// sa-mp's ClientFindScreenshotFilename: the first free screens\sa-mp-NNN.png, the last name when all are taken
static int FindScreenshotFilename(char* path, size_t size)
{
    int index;
    for (index = s_nFirstFree;; index++)
    {
        snprintf(path, size, "%s\\screens\\sa-mp-%03i.png", ClientGetDataDirectory(), index);
        if (index == MAX_SCREENSHOTS - 1 || !PathExists(path))
            break;
    }
    // a screenshot still being written has no file yet
    s_nFirstFree = index < MAX_SCREENSHOTS - 1 ? index + 1 : index;
    return index;
}

static void WriteToFile(void* context, void* data, int size)
{
    fwrite(data, 1, size, (FILE*)context);
}

// the png's encoding takes far longer than the frame, it's done off the main thread
static void WriteScreenshots()
{
    for (;;)
    {
        Screenshot shot;
        {
            std::lock_guard<std::mutex> lock(s_mutex);
            if (s_pending.empty())
            {
                s_bWriting = false;
                return;
            }
            shot = std::move(s_pending.front());
            s_pending.pop_front();
        }
        const size_t numPixels = (size_t)shot.width * shot.height;
        for (size_t i = 0; i < numPixels; i++)
        {
            shot.pixels[i * 3 + 0] = shot.pixels[i * 4 + 0];
            shot.pixels[i * 3 + 1] = shot.pixels[i * 4 + 1];
            shot.pixels[i * 3 + 2] = shot.pixels[i * 4 + 2];
        }
        bool bSaved = false;
        FILE* file = fopen(shot.path.c_str(), "wb");
        if (file)
        {
            bSaved = stbi_write_png_to_func(WriteToFile, file, shot.width, shot.height, 3, shot.pixels.data(), shot.width * 3) != 0;
            bSaved = fclose(file) == 0 && bSaved;
        }
        std::lock_guard<std::mutex> lock(s_mutex);
        s_saved.push_back({shot.index, bSaved});
    }
}

// deviation: sa-mp saves the front buffer's client area through D3DXSaveSurfaceToFile, here stb writes the frame
// being presented (psGrabScreen reads it back)
static bool GrabClientArea(Screenshot& shot)
{
    rw::Image* pImage = psGrabScreen(Scene.camera);
    if (!pImage)
        return false;
    shot.width = pImage->width;
    shot.height = pImage->height;
    // rgba rows, the writer packs them to rgb
    shot.pixels.resize((size_t)shot.width * shot.height * 4);
    for (int32 y = 0; y < shot.height; y++)
        memcpy(shot.pixels.data() + (size_t)y * shot.width * 4, pImage->pixels + y * pImage->stride, shot.width * 4);
    pImage->destroy();
    return true;
}

static void TakeScreenshot()
{
    char path[GAME_MAX_PATH];
    char resolved[MAX_RESOLVED_PATH];
    Screenshot shot;
    shot.index = FindScreenshotFilename(path, sizeof(path));
    // the path's resolve isn't thread safe (the case cache), it's done here
    shot.path = ResolveGamePath(path, resolved, sizeof(resolved));
    if (!GrabClientArea(shot))
    {
        pChatWindow->AddDebugMessage("Unable to save screenshot.");
        return;
    }
    bool bStart;
    {
        std::lock_guard<std::mutex> lock(s_mutex);
        s_pending.push_back(std::move(shot));
        bStart = !s_bWriting;
        s_bWriting = true;
    }
    if (!bStart)
        return;
    // the last writer has ended or is about to
    if (s_writer.thread.joinable())
        s_writer.thread.join();
    s_writer.thread = std::thread(WriteScreenshots);
}

void ClientProcessScreenshot()
{
    if (s_bRequested)
    {
        s_bRequested = false;
        if (pChatWindow)
            TakeScreenshot();
    }

    std::vector<SavedScreenshot> saved;
    {
        std::lock_guard<std::mutex> lock(s_mutex);
        if (s_saved.empty())
            return;
        saved.swap(s_saved);
    }
    if (!pChatWindow)
        return;
    for (const SavedScreenshot& shot : saved)
    {
        if (shot.saved)
            pChatWindow->AddInfoMessage("Screenshot Taken - sa-mp-%03i.png", shot.index);
        else
            pChatWindow->AddDebugMessage("Unable to save screenshot.");
    }
}
