// The imgui menu: dear imgui's context, its sdl3 input and its renderer on librw's device
#include "ImGuiMenu.h"

#include "GraphicsMenu.h"
#include "cmdwindow.h"
#include "console.h"

#include <imgui.h>
#include <imgui_impl_sdl3.h>
#ifdef RW_VULKAN
#include <imgui_impl_vulkan.h>
#else
#include <imgui_impl_opengl3.h>
#endif
#include "../FrontEnd/Frontend.h"
#include "../Network/nethooks.h"
#include "../app/keyboard.h"
#include "DXUT/fontrender.h"

#include <tracy/Tracy.hpp>

// the key that opens and closes the menu: free in the game and in sa-mp (f6-f10 are sa-mp's)
static const SDL_Scancode IMGUI_MENU_KEY = SDL_SCANCODE_F11;
// the font's height in pixels imgui's default style is sized for: the style grows with sa-mp's font past it
static const float IMGUI_MENU_STYLE_FONT_SIZE = 13.0f;
// the menu's font against sa-mp's chat font: the chat's is too big for a settings window
static const float IMGUI_MENU_FONT_SCALE = 1.0f / 1.5f;

static bool s_bInitialised;
// the graphics menu, the console is CConsole's
static bool s_bOpen;
// the text the console's key types is dropped
static bool s_bDropText;
// a frame was built since the last draw
static bool s_bFrameReady;
// the last frame's drawing is the overlay's alone, CImGuiMenu::Frame can show it again
static bool s_bOverlayDrawn;
// keys whose press the menu took, their release is the menu's too
static bool s_bKeyTaken[SDL_SCANCODE_COUNT];
// buttons whose press went to sa-mp's cursor, their release goes there too
static SDL_MouseButtonFlags s_passedButtons;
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
    CConsole::InitFonts();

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
    CConsole::SetOpen(false);
}

bool CImGuiMenu::IsOpen()
{
    return s_bOpen || CConsole::IsOpen();
}

// nothing held or pressed carries over
static void ResetInput()
{
    s_bFrameReady = false;
    ImGuiIO& io = ImGui::GetIO();
    io.ClearInputKeys();
    io.ClearInputMouse();
}

void CImGuiMenu::SetOpen(bool bOpen)
{
    if (!s_bInitialised || bOpen == s_bOpen)
        return;

    s_bOpen = bOpen;
    ResetInput();
}

static void SetConsoleOpen(bool bOpen)
{
    if (bOpen == CConsole::IsOpen())
        return;
    CConsole::SetOpen(bOpen);
    ResetInput();
}

bool CImGuiMenu::WantsTextInput()
{
    // the console has the keyboard while it's open
    return CConsole::IsOpen() || (s_bOpen && ImGui::GetIO().WantTextInput);
}

// like sa-mp's scoreboard the keyboard stays the game's, the menu takes only its key, esc and a focused text field's.
// The console has all of it, as sampfuncs' did
static bool ProcessKey(const SDL_Event& event)
{
    const SDL_KeyboardEvent& key = event.key;
    SDL_Scancode scancode = key.scancode;

    if (!key.down)
    {
        if (scancode == SDL_SCANCODE_GRAVE)
            s_bDropText = false;
        if (s_bKeyTaken[scancode])
        {
            s_bKeyTaken[scancode] = false;
            if (CImGuiMenu::IsOpen())
                ImGui_ImplSDL3_ProcessEvent(&event);
            return true;
        }
        // the game had the press, it gets the release too so nothing stays held
        if (CImGuiMenu::IsOpen())
            ImGui_ImplSDL3_ProcessEvent(&event);
        return false;
    }

    if (scancode == IMGUI_MENU_KEY)
    {
        // not over the pause menu
        if (!key.repeat && !FrontEndMenuManager.IsField5cSet())
            CImGuiMenu::SetOpen(!s_bOpen);
        s_bKeyTaken[scancode] = true;
        return true;
    }
    if (CConsole::IsToggleKey(scancode))
    {
        // sampfuncs': not over the pause menu or while sa-mp's chat input or a menu text field is
        bool bMenuTyping = s_bOpen && ImGui::GetIO().WantTextInput;
        bool bChatTyping = pCmdWindow && pCmdWindow->IsActive();
        if (CConsole::IsOpen() || (!FrontEndMenuManager.IsField5cSet() && !bMenuTyping && !bChatTyping))
        {
            if (!key.repeat)
                SetConsoleOpen(!CConsole::IsOpen());
            s_bDropText = true;
            s_bKeyTaken[scancode] = true;
            return true;
        }
    }
    if (!CImGuiMenu::IsOpen())
    {
        s_bKeyTaken[scancode] = false;
        return false;
    }

    // esc closes the console first
    if (scancode == SDL_SCANCODE_ESCAPE && CConsole::IsOpen())
    {
        if (!key.repeat)
            SetConsoleOpen(false);
        s_bKeyTaken[scancode] = true;
        return true;
    }
    if (CImGuiMenu::WantsTextInput())
    {
        ImGui_ImplSDL3_ProcessEvent(&event);
        // a key held from before keeps its release for the game
        if (!key.repeat)
            s_bKeyTaken[scancode] = true;
        return true;
    }
    // esc only closes the menu, not the chat input, a dialog or the pause menu
    if (scancode == SDL_SCANCODE_ESCAPE)
    {
        if (!key.repeat)
            CImGuiMenu::SetOpen(false);
        s_bKeyTaken[scancode] = true;
        return true;
    }

    // imgui sees it too, for its modifiers (ctrl+click on a slider)
    ImGui_ImplSDL3_ProcessEvent(&event);
    s_bKeyTaken[scancode] = false;
    return false;
}

// the mouse is the menu's, the game never gets it. sa-mp's cursor gets what's off the menu's window
static bool ProcessMouse(const SDL_Event& event)
{
    if (event.type == SDL_EVENT_MOUSE_BUTTON_UP)
    {
        SDL_MouseButtonFlags button = SDL_BUTTON_MASK(event.button.button);
        if (s_passedButtons & button)
        {
            s_passedButtons &= ~button;
            if (CImGuiMenu::IsOpen())
                ImGui_ImplSDL3_ProcessEvent(&event);
            return false;
        }
    }
    if (!CImGuiMenu::IsOpen())
        return false;

    ImGui_ImplSDL3_ProcessEvent(&event);
    if (ImGui::GetIO().WantCaptureMouse || !NetHook_GuiCursorVisible())
        return true;

    if (event.type == SDL_EVENT_MOUSE_BUTTON_DOWN)
        s_passedButtons |= SDL_BUTTON_MASK(event.button.button);
    return false;
}

bool CImGuiMenu::ProcessEvent(const SDL_Event& event)
{
    if (!s_bInitialised)
        return false;

    switch (event.type)
    {
        case SDL_EVENT_KEY_DOWN:
        case SDL_EVENT_KEY_UP:
            return ProcessKey(event);

        case SDL_EVENT_TEXT_INPUT:
            // the console's key's
            if (s_bDropText)
            {
                s_bDropText = false;
                return true;
            }
            [[fallthrough]];
        case SDL_EVENT_TEXT_EDITING:
            // typed text is sa-mp's chat input's unless a menu text field or the console has the focus
            if (!WantsTextInput())
                return false;
            ImGui_ImplSDL3_ProcessEvent(&event);
            return true;

        case SDL_EVENT_MOUSE_MOTION:
        case SDL_EVENT_MOUSE_BUTTON_DOWN:
        case SDL_EVENT_MOUSE_BUTTON_UP:
        case SDL_EVENT_MOUSE_WHEEL:
            return ProcessMouse(event);

        default:
            // the focus and the mouse leaving the window
            if (IsOpen())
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
    if (!s_bInitialised || (!IsOpen() && !CConsole::HasOverlay()))
        return;
    if (FrontEndMenuManager.IsField5cSet())
    {
        SetOpen(false);
        SetConsoleOpen(false);
        return;
    }

    ZoneScopedN("ImGuiMenu frame");

#ifdef RW_VULKAN
    // a new swapchain of another format needs another pipeline
    rw::vk::OverlayInfo info;
    rw::vk::getOverlayInfo(&info);
    if ((VkFormat)info.colorFormat != s_colorFormat)
    {
        s_bOverlayDrawn = false;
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
            CConsole::SetOpen(false);
            return;
        }
    }
#endif
    // optimisation: the overlay alone is drawn again when it changes, else what the last frame drew is
    bool bOverlayChanged = CConsole::UpdateOverlay();
    if (!IsOpen() && !bOverlayChanged && s_bOverlayDrawn)
    {
        s_bFrameReady = true;
        return;
    }
    s_bOverlayDrawn = !IsOpen();

#ifdef RW_VULKAN
    ImGui_ImplVulkan_NewFrame();
#else
    ImGui_ImplOpenGL3_NewFrame();
#endif
    // the fps counter alone leaves the cursor to the game
    ImGuiIO& io = ImGui::GetIO();
    if (IsOpen())
        io.ConfigFlags &= ~ImGuiConfigFlags_NoMouseCursorChange;
    else
        io.ConfigFlags |= ImGuiConfigFlags_NoMouseCursorChange;
    ImGui_ImplSDL3_NewFrame();
    UpdateScale();
    ImGui::NewFrame();

    bool bOpen = true;
    if (s_bOpen)
        CGraphicsMenu::Draw(&bOpen);
    CConsole::Draw(s_fScale);

    ImGui::Render();
    s_bFrameReady = true;

    if (!bOpen)
        SetOpen(false);
}
