// moonimgui's renderer on the game's im2d, as mimgui's: textures are rasters, the clip rectangles are cut on the cpu
#include "../../../../GUI/DXUT/guibase.h"
#include "../../../../platform/platform.h"
#include "../../../../Text/charset.h"
#include "moonimgui.h"

#include <SDL3/SDL.h>

#include <string>
#include <vector>

namespace moonimgui
{

struct Backend
{
    rw::Raster* pFontRaster;
    uint64_t time;
};

static const char* GetClipboardText(void*)
{
    static std::string text;
    char* p = SDL_GetClipboardText();
    text = p ? p : "";
    SDL_free(p);
    return text.c_str();
}

static void SetClipboardText(void*, const char* text)
{
    SDL_SetClipboardText(text);
}

Backend* BackendCreate()
{
    ImGuiIO& io = ImGui::GetIO();
    io.GetClipboardTextFn = GetClipboardText;
    io.SetClipboardTextFn = SetClipboardText;
    io.ClipboardUserData = nullptr;
    Backend* pBackend = new Backend{};
    pBackend->time = SDL_GetPerformanceCounter();
    return pBackend;
}

void BackendInvalidateFonts(Backend* pBackend)
{
    if (!pBackend->pFontRaster)
        return;
    pBackend->pFontRaster->destroy();
    pBackend->pFontRaster = nullptr;
    ImGui::GetIO().Fonts->TexID = nullptr;
}

void BackendDestroy(Backend* pBackend)
{
    BackendInvalidateFonts(pBackend);
    delete pBackend;
}

static void CreateFontsTexture(Backend* pBackend)
{
    BackendInvalidateFonts(pBackend);
    ImGuiIO& io = ImGui::GetIO();
    unsigned char* pixels;
    int width, height;
    io.Fonts->GetTexDataAsRGBA32(&pixels, &width, &height);

    GuiImage image;
    image.width = width;
    image.height = height;
    image.pixels.resize((size_t)width * height);
    for (size_t i = 0; i < image.pixels.size(); i++)
    {
        const unsigned char* p = &pixels[i * 4];
        image.pixels[i] = ((uint32)p[3] << 24) | ((uint32)p[0] << 16) | ((uint32)p[1] << 8) | p[2];
    }
    pBackend->pFontRaster = GuiCreateRaster(image, false);
    io.Fonts->TexID = pBackend->pFontRaster;
}

// the context that has the system cursor this frame
static ImGuiContext* s_pCursorContext;

void BackendNewFrame(Backend* pBackend)
{
    ImGuiIO& io = ImGui::GetIO();
    // a font added since the texture was made cleared the atlas' pixels
    if (!pBackend->pFontRaster || !io.Fonts->TexPixelsRGBA32 || io.Fonts->TexID != pBackend->pFontRaster)
        CreateFontsTexture(pBackend);

    io.DisplaySize = ImVec2((float)GuiScreenWidth(), (float)GuiScreenHeight());
    uint64_t time = SDL_GetPerformanceCounter();
    io.DeltaTime = (float)((double)(time - pBackend->time) / (double)SDL_GetPerformanceFrequency());
    // imgui asserts on a zero step
    if (io.DeltaTime <= 0.0f)
        io.DeltaTime = 1.0f / 1000.0f;
    pBackend->time = time;

    SDL_Keymod mod = SDL_GetModState();
    io.KeyCtrl = (mod & SDL_KMOD_CTRL) != 0;
    io.KeyShift = (mod & SDL_KMOD_SHIFT) != 0;
    io.KeyAlt = (mod & SDL_KMOD_ALT) != 0;
    io.KeySuper = false;

    if (io.WantMoveMouse)
        GuiSetMousePos((int)io.MousePos.x, (int)io.MousePos.y);
    // the system cursor in imgui's shapes over samp's, as the original's SetCursor
    if (GuiClaimCursor())
        s_pCursorContext = ImGui::GetCurrentContext();
    else if (s_pCursorContext == ImGui::GetCurrentContext())
        s_pCursorContext = nullptr;
    io.MousePos = ImVec2(-FLT_MAX, -FLT_MAX);
    if (SDL_GetKeyboardFocus())
    {
        POINT point;
        GuiGetCursorPos(&point);
        io.MousePos = ImVec2((float)point.x, (float)point.y);
    }
}

void BackendInputCharacter(unsigned int character)
{
    ImGuiIO& io = ImGui::GetIO();
    if (character < 0x80)
    {
        io.AddInputCharacter((ImWchar)character);
        return;
    }
    char ansi[2] = {(char)character, 0};
    char utf8[8];
    if (ServerToUtf8(ansi, utf8, sizeof(utf8)))
        io.AddInputCharactersUTF8(utf8);
}

// a triangle's corner while it's cut to the clip rectangle
struct ClipVertex
{
    float x, y, u, v;
    float color[4];
};

static ClipVertex MakeClipVertex(const ImDrawVert& vertex)
{
    ClipVertex out;
    out.x = vertex.pos.x;
    out.y = vertex.pos.y;
    out.u = vertex.uv.x;
    out.v = vertex.uv.y;
    for (int i = 0; i < 4; i++)
        out.color[i] = (float)((vertex.col >> (i * 8)) & 0xff);
    return out;
}

// one side of the rectangle (Sutherland-Hodgman): what lies past bound on the axis is cut off, the kept side's sign
static int ClipPolygon(const ClipVertex* in, int count, ClipVertex* out, int axis, float bound, float side)
{
    int n = 0;
    for (int i = 0; i < count; i++)
    {
        const ClipVertex& a = in[i];
        const ClipVertex& b = in[(i + 1) % count];
        float da = ((axis ? a.y : a.x) - bound) * side;
        float db = ((axis ? b.y : b.x) - bound) * side;
        if (da >= 0.0f)
            out[n++] = a;
        if ((da >= 0.0f) != (db >= 0.0f))
        {
            float t = da / (da - db);
            ClipVertex& c = out[n++];
            c.x = a.x + (b.x - a.x) * t;
            c.y = a.y + (b.y - a.y) * t;
            c.u = a.u + (b.u - a.u) * t;
            c.v = a.v + (b.v - a.v) * t;
            for (int k = 0; k < 4; k++)
                c.color[k] = a.color[k] + (b.color[k] - a.color[k]) * t;
        }
    }
    return n;
}

static void SetVertex(rw::RWDEVICE::Im2DVertex& out, float x, float y, float u, float v, uint32 abgr)
{
    // imgui's colours are r in the low byte
    uint32 argb = (abgr & 0xff00ff00) | ((abgr & 0xff) << 16) | ((abgr >> 16) & 0xff);
    float offset = GuiPixelOffset();
    GuiSetVertex(out, x + offset, y + offset, u, v, argb);
}

static uint32 ClipVertexColor(const ClipVertex& vertex)
{
    uint32 color = 0;
    for (int i = 0; i < 4; i++)
        color |= (uint32)(vertex.color[i] + 0.5f) << (i * 8);
    return color;
}

static void SetupRenderState()
{
    rw::SetRenderState(rw::VERTEXALPHA, TRUE);
    rw::SetRenderState(rw::SRCBLEND, rw::BLENDSRCALPHA);
    rw::SetRenderState(rw::DESTBLEND, rw::BLENDINVSRCALPHA);
    rw::SetRenderState(rw::ZTESTENABLE, FALSE);
    rw::SetRenderState(rw::ZWRITEENABLE, FALSE);
    rw::SetRenderState(rw::CULLMODE, rw::CULLNONE);
    rw::SetRenderState(rw::FOGENABLE, FALSE);
    rw::SetRenderState(rw::TEXTUREFILTER, rw::Texture::LINEAR);
    rw::SetRenderState(rw::TEXTUREADDRESS, rw::Texture::CLAMP);
}

void BackendRender(Backend* pBackend, ImDrawData* pData)
{
    if (s_pCursorContext && s_pCursorContext == ImGui::GetCurrentContext())
        GuiSetCursorShape(ImGui::GetMouseCursor());
    if (!pData || !pData->Valid || pData->CmdListsCount == 0)
        return;

    static const int32 states[] = {rw::VERTEXALPHA, rw::SRCBLEND, rw::DESTBLEND, rw::ZTESTENABLE, rw::ZWRITEENABLE,
        rw::CULLMODE, rw::FOGENABLE, rw::TEXTUREFILTER, rw::TEXTUREADDRESS};
    uint32 saved[sizeof(states) / sizeof(states[0])];
    for (size_t i = 0; i < sizeof(states) / sizeof(states[0]); i++)
        saved[i] = rw::GetRenderState(states[i]);
    void* pSavedRaster = rw::GetRenderStatePtr(rw::TEXTURERASTER);
    SetupRenderState();

    static std::vector<rw::RWDEVICE::Im2DVertex> vertices;
    static std::vector<uint16> indices;
    static std::vector<rw::RWDEVICE::Im2DVertex> clipped;

    for (int l = 0; l < pData->CmdListsCount; l++)
    {
        const ImDrawList* pList = pData->CmdLists[l];
        const ImDrawVert* pVertices = pList->VtxBuffer.Data;
        const ImDrawIdx* pIndices = pList->IdxBuffer.Data;
        vertices.resize(pList->VtxBuffer.Size);
        for (int i = 0; i < pList->VtxBuffer.Size; i++)
        {
            const ImDrawVert& v = pVertices[i];
            SetVertex(vertices[i], v.pos.x, v.pos.y, v.uv.x, v.uv.y, v.col);
        }

        const ImDrawIdx* pCmdIndices = pIndices;
        for (int c = 0; c < pList->CmdBuffer.Size; pCmdIndices += pList->CmdBuffer[c].ElemCount, c++)
        {
            const ImDrawCmd& cmd = pList->CmdBuffer[c];
            if (cmd.UserCallback)
            {
                cmd.UserCallback(pList, &cmd);
                continue;
            }
            float x0 = cmd.ClipRect.x, y0 = cmd.ClipRect.y, x1 = cmd.ClipRect.z, y1 = cmd.ClipRect.w;
            if (x1 <= x0 || y1 <= y0 || cmd.ElemCount == 0)
                continue;
            rw::SetRenderStatePtr(rw::TEXTURERASTER, cmd.TextureId);

            uint32 first = 0xffffffff, last = 0;
            for (unsigned int i = 0; i < cmd.ElemCount; i++)
            {
                first = pCmdIndices[i] < first ? pCmdIndices[i] : first;
                last = pCmdIndices[i] > last ? pCmdIndices[i] : last;
            }
            bool bInside = true;
            for (uint32 i = first; i <= last && bInside; i++)
            {
                float x = pVertices[i].pos.x, y = pVertices[i].pos.y;
                bInside = x >= x0 && x <= x1 && y >= y0 && y <= y1;
            }

            if (bInside)
            {
                indices.resize(cmd.ElemCount);
                for (unsigned int i = 0; i < cmd.ElemCount; i++)
                    indices[i] = (uint16)(pCmdIndices[i] - first);
                rw::im2d::RenderIndexedPrimitive(rw::PRIMTYPETRILIST, &vertices[first], last - first + 1,
                    indices.data(), cmd.ElemCount);
                continue;
            }

            clipped.clear();
            for (unsigned int i = 0; i + 2 < cmd.ElemCount; i += 3)
            {
                ClipVertex polygon[9], temp[9];
                for (int k = 0; k < 3; k++)
                    polygon[k] = MakeClipVertex(pVertices[pCmdIndices[i + k]]);
                int n = 3;
                n = ClipPolygon(polygon, n, temp, 0, x0, 1.0f);
                n = ClipPolygon(temp, n, polygon, 0, x1, -1.0f);
                n = ClipPolygon(polygon, n, temp, 1, y0, 1.0f);
                n = ClipPolygon(temp, n, polygon, 1, y1, -1.0f);
                for (int k = 1; k + 1 < n; k++)
                {
                    const ClipVertex* fan[3] = {&polygon[0], &polygon[k], &polygon[k + 1]};
                    for (const ClipVertex* p : fan)
                    {
                        clipped.emplace_back();
                        SetVertex(clipped.back(), p->x, p->y, p->u, p->v, ClipVertexColor(*p));
                    }
                }
            }
            if (!clipped.empty())
                rw::im2d::RenderPrimitive(rw::PRIMTYPETRILIST, clipped.data(), (int32)clipped.size());
        }
    }

    for (size_t i = 0; i < sizeof(states) / sizeof(states[0]); i++)
        rw::SetRenderState(states[i], saved[i]);
    rw::SetRenderStatePtr(rw::TEXTURERASTER, pSavedRaster);
}

void* BackendCreateTextureFromMemory(const void* pData, size_t size)
{
    GuiImage image;
    if (!pData || !GuiLoadImageFromMemory((const uint8*)pData, (int)size, image))
        return nullptr;
    return GuiCreateRaster(image, false);
}

void* BackendCreateTextureFromFile(const char* path)
{
    // the disk's file, not the archive's
    FILE* f = path ? GameFOpen(path, "rb") : nullptr;
    if (!f)
        return nullptr;
    std::vector<uint8> data;
    fseek(f, 0, SEEK_END);
    long size = ftell(f);
    fseek(f, 0, SEEK_SET);
    if (size > 0)
    {
        data.resize(size);
        if (fread(data.data(), 1, size, f) != (size_t)size)
            data.clear();
    }
    fclose(f);
    if (data.empty())
        return nullptr;
    return BackendCreateTextureFromMemory(data.data(), data.size());
}

void BackendReleaseTexture(void* pTexture)
{
    if (pTexture)
        ((rw::Raster*)pTexture)->destroy();
}

} // namespace moonimgui
