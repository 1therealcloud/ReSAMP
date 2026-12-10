// The imgui menu: dear imgui's context, its sdl3 input and its renderer on librw's device
#include "ImGuiMenu.h"

#include "GraphicsMenu.h"

#include <imgui.h>
#include <imgui_impl_sdl3.h>
#ifdef RW_VULKAN
#include <imgui_impl_vulkan.h>
#else
#include <imgui_impl_opengl3.h>
#endif
#include <tracy/Tracy.hpp>
#include "DXUT/fontrender.h"

// the key that opens and closes the menu: free in the game and in sa-mp (f6-f10 are sa-mp's)
static const SDL_Scancode IMGUI_MENU_KEY = SDL_SCANCODE_F11;
// the font's height in pixels imgui's default style is sized for: the style grows with sa-mp's font past it
static const float IMGUI_MENU_STYLE_FONT_SIZE = 13.0f;
// the menu's font against sa-mp's chat font: the chat's is too big for a settings window
static const float IMGUI_MENU_FONT_SCALE = 1.0f / 1.5f;

static bool s_bInitialised;
static bool s_bOpen;
// a frame was built since the last draw
static bool s_bFrameReady;
// the font's height the style was sized for
static float s_fScale;
#ifdef RW_VULKAN
// the swapchain's format the pipeline was made for
static VkFormat s_colorFormat;
#endif

#ifdef RW_VULKAN
static bool InitRenderer()
{
    rw::vk::OverlayInfo info;
    rw::vk::getOverlayInfo(&info);

    s_colorFormat = (VkFormat)info.colorFormat;

    ImGui_ImplVulkan_InitInfo init = {};
    init.ApiVersion = info.apiVersion;
    init.Instance = info.instance;
    init.PhysicalDevice = info.physDevice;
    init.Device = info.device;
    init.QueueFamily = info.queueFamily;
    init.Queue = info.queue;
    // its own pool, for the font atlas
    init.DescriptorPoolSize = IMGUI_IMPL_VULKAN_MINIMUM_SAMPLED_IMAGE_POOL_SIZE;
    init.MinImageCount = 2;
    // its buffers go round as many draws: a frame's are free again once librw's frames in flight are done with them
    init.ImageCount = SDL_max(SDL_max(info.numImages, info.numFrames), init.MinImageCount);
    init.UseDynamicRendering = true;
    init.PipelineInfoMain.MSAASamples = VK_SAMPLE_COUNT_1_BIT;
    init.PipelineInfoMain.PipelineRenderingCreateInfo = {VK_STRUCTURE_TYPE_PIPELINE_RENDERING_CREATE_INFO};
    init.PipelineInfoMain.PipelineRenderingCreateInfo.colorAttachmentCount = 1;
    init.PipelineInfoMain.PipelineRenderingCreateInfo.pColorAttachmentFormats = &s_colorFormat;
    return ImGui_ImplVulkan_Init(&init);
}

static void ShutdownRenderer()
{
    // it waits for the device, which needs the queue to itself
    rw::vk::lockQueue();
    ImGui_ImplVulkan_Shutdown();
    rw::vk::unlockQueue();
}

// the font atlas's uploads submit to the queue librw's present thread uses, so they're done here with it held, ahead of
// the draw that would do them without
static void UpdateTextures(ImDrawData* pData)
{
    if (!pData->Textures)
        return;

    bool bLocked = false;
    for (ImTextureData* pTexture : *pData->Textures)
    {
        if (pTexture->Status == ImTextureStatus_OK)
            continue;
        if (!bLocked)
        {
            rw::vk::lockQueue();
            bLocked = true;
        }
        ImGui_ImplVulkan_UpdateTexture(pTexture);
    }
    if (bLocked)
        rw::vk::unlockQueue();
}

// librw's overlay: in the frame's rendering of the swapchain image
static void DrawOverlay(VkCommandBuffer cmd)
{
    if (!s_bFrameReady)
        return;
    s_bFrameReady = false;

    ZoneScopedN("ImGuiMenu render");
    ImDrawData* pData = ImGui::GetDrawData();
    UpdateTextures(pData);
    ImGui_ImplVulkan_RenderDrawData(pData, cmd);
}
#else
static bool InitRenderer()
{
    // its gl loader is the desktop one
    if (rw::gl3::gl3Caps.gles)
        return false;
    return ImGui_ImplOpenGL3_Init(rw::gl3::gl3Caps.glversion >= 32 ? "#version 150" : "#version 130");
}

static void ShutdownRenderer()
{
    ImGui_ImplOpenGL3_Shutdown();
}

// librw's overlay: before the swap, into the window's framebuffer
static void DrawOverlay()
{
    if (!s_bFrameReady)
        return;
    s_bFrameReady = false;

    ZoneScopedN("ImGuiMenu render");
    ImGui_ImplOpenGL3_RenderDrawData(ImGui::GetDrawData());
}
#endif

void CImGuiMenu::Init(SDL_Window* pWindow)
{
    if (s_bInitialised || !pWindow)
        return;

    IMGUI_CHECKVERSION();
    ImGui::CreateContext();
    ImGuiIO& io = ImGui::GetIO();
    // the windows' places aren't kept in an imgui.ini in the game's folder
    io.IniFilename = NULL;
    io.Fonts->AddFontDefaultVector();

#ifdef RW_VULKAN
    bool bPlatform = ImGui_ImplSDL3_InitForVulkan(pWindow);
#else
    bool bPlatform = ImGui_ImplSDL3_InitForOpenGL(pWindow, SDL_GL_GetCurrentContext());
#endif
    if (!bPlatform)
    {
        ImGui::DestroyContext();
        return;
    }
    // sdl's text input stays on for sa-mp's gui, imgui mustn't stop it
    ImGui::GetPlatformIO().Platform_SetImeDataFn = NULL;

    if (!InitRenderer())
    {
        ImGui_ImplSDL3_Shutdown();
        ImGui::DestroyContext();
        return;
    }

#ifdef RW_VULKAN
    rw::vk::setOverlayCallback(DrawOverlay);
#else
    rw::gl3::setOverlayCallback(DrawOverlay);
#endif
    s_fScale = 0.0f;
    s_bInitialised = true;
}

void CImGuiMenu::Shutdown()
{
    if (!s_bInitialised)
        return;

#ifdef RW_VULKAN
    rw::vk::setOverlayCallback(NULL);
#else
    rw::gl3::setOverlayCallback(NULL);
#endif
    ShutdownRenderer();
    ImGui_ImplSDL3_Shutdown();
    ImGui::DestroyContext();
    s_bInitialised = false;
    s_bOpen = false;
    s_bFrameReady = false;
}

bool CImGuiMenu::IsOpen()
{
    return s_bOpen;
}

void CImGuiMenu::SetOpen(bool bOpen)
{
    if (!s_bInitialised || bOpen == s_bOpen)
        return;

    s_bOpen = bOpen;
    s_bFrameReady = false;
    // nothing held or pressed carries over
    ImGuiIO& io = ImGui::GetIO();
    io.ClearInputKeys();
    io.ClearInputMouse();
}

bool CImGuiMenu::ProcessEvent(const SDL_Event& event)
{
    if (!s_bInitialised)
        return false;

    switch (event.type)
    {
        case SDL_EVENT_KEY_DOWN:
        case SDL_EVENT_KEY_UP:
            if (event.key.scancode == IMGUI_MENU_KEY)
            {
                if (event.key.down && !event.key.repeat)
                    SetOpen(!s_bOpen);
                return true;
            }
            if (!s_bOpen)
                return false;
            if (event.key.down && !event.key.repeat && event.key.scancode == SDL_SCANCODE_ESCAPE)
            {
                SetOpen(false);
                return true;
            }
            ImGui_ImplSDL3_ProcessEvent(&event);
            return true;

        case SDL_EVENT_TEXT_INPUT:
        case SDL_EVENT_TEXT_EDITING:
        case SDL_EVENT_MOUSE_MOTION:
        case SDL_EVENT_MOUSE_BUTTON_DOWN:
        case SDL_EVENT_MOUSE_BUTTON_UP:
        case SDL_EVENT_MOUSE_WHEEL:
            if (!s_bOpen)
                return false;
            ImGui_ImplSDL3_ProcessEvent(&event);
            return true;

        default:
            // the focus and the mouse leaving the window
            if (s_bOpen)
                ImGui_ImplSDL3_ProcessEvent(&event);
            return false;
    }
}

// the font follows sa-mp's chat font's height (by the screen's width and /fontsize), the style's sizes go with it
static void UpdateScale()
{
    float fFontSize = SDL_roundf((float)FontGetHeight() * IMGUI_MENU_FONT_SCALE);
    if (fFontSize == s_fScale)
        return;
    s_fScale = fFontSize;

    ImGuiStyle style;
    ImGui::StyleColorsDark(&style);
    style.ScaleAllSizes(fFontSize / IMGUI_MENU_STYLE_FONT_SIZE);
    style.FontSizeBase = fFontSize;
    ImGui::GetStyle() = style;
}

void CImGuiMenu::Frame()
{
    if (!s_bInitialised || !s_bOpen)
        return;

    ZoneScopedN("ImGuiMenu frame");

#ifdef RW_VULKAN
    // a new swapchain of another format needs another pipeline
    rw::vk::OverlayInfo info;
    rw::vk::getOverlayInfo(&info);
    if ((VkFormat)info.colorFormat != s_colorFormat)
    {
        ShutdownRenderer();
        if (!InitRenderer())
        {
            // the menu's off from here
            rw::vk::setOverlayCallback(NULL);
            ImGui_ImplSDL3_Shutdown();
            ImGui::DestroyContext();
            s_bInitialised = false;
            s_bOpen = false;
            s_bFrameReady = false;
            return;
        }
    }
    ImGui_ImplVulkan_NewFrame();
#else
    ImGui_ImplOpenGL3_NewFrame();
#endif
    ImGui_ImplSDL3_NewFrame();
    UpdateScale();
    ImGui::NewFrame();

    bool bOpen = true;
    CGraphicsMenu::Draw(&bOpen);

    ImGui::Render();
    s_bFrameReady = true;

    if (!bOpen)
        SetOpen(false);
}
