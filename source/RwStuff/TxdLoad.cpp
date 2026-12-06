#include "../Core/Directory.h"
#include "../Core/FileMgr.h"
#include "../Core/Pad.h"
#include "../Core/Timer.h"
#include "../Core/dma.h"
#include "../Effects/fx.h"
#include "../FrontEnd/loadingscreen.h"
#include "../Maths/Rect.h"
#include "../Renderer/color.h"
#include "../Renderer/font.h"
#include "../Renderer/sprite2d.h"
#include "../Text/text.h"
#include "../skeleton/skeleton.h"

// the original's file works out Camera.h's constants at startup (8556a0, #383)
#include "../Core/Camera.h"

// gGameState and MessageLoop
#include "../win/osw.h"
// DoRWStuffStartOfFrame, DoRWStuffEndOfFrame (PC's takes nothing, where Android's takes a bool) and LoadingScreen
#include "../Core/Main.h"
#include "handy.h"

typedef struct _rwStreamTexDictionary rwStreamTexDictionary;

struct _rwStreamTexDictionary
{
    uint16 numTextures; // 0x0
    uint16 deviceId;    // 0x2
};

// Android's, defined the other way round: the original's .bss (c87fe8-c88000) has them in Android's order, and the
// precompiled header lays out the last defined first
// labelled anisotropySupported: PC's counterpart of Android's CheckAniso (isAnisotropySupported, 0x746940) sets it from
// the D3D9 caps
extern "C" bool anisotropySupported = 0;
int32 texNumLoaded;
float texLoadTime;

static int32 numberTextures = -1;
static int32 streamPosition;

rw::Texture* destroyTexture(rw::Texture* pTexture, void* data)
{
    pTexture->destroy();

    return NULL;
}

rw::Texture* RwTextureGtaStreamRead(rw::Stream* stream)
{
    uint32 size, version;
    rw::Texture* pTexture;

    if (!rw::findChunk(stream, rw::ID_TEXTURENATIVE, &size, &version))
    {
        return NULL;
    }

    float t = CTimer::GetCurrentTimeInCycles() / (float)CTimer::GetCyclesPerMillisecond();

    pTexture = rw::Texture::streamReadNative(stream);
    if (!pTexture)
    {
        return NULL;
    }
    // deviation: the pc txds hold d3d rasters, which librw's gl3 can't draw, so they're converted as they load
    pTexture->raster = rw::Raster::convertTexToCurrentPlatform(pTexture->raster);

    if (gGameState == 8)
    {
        t = CTimer::GetCurrentTimeInCycles() / (float)CTimer::GetCyclesPerMillisecond() - t;
        texLoadTime = (texLoadTime * texNumLoaded + t) / (texNumLoaded + 1);
        texNumLoaded++;
    }

    // PC's returns early here, where Android's wraps the filter mode in if (pTexture), and sets the anisotropy too
    if (!pTexture)
    {
        return NULL;
    }

    uint32 texFilterMode = pTexture->getFilter();

    if (texFilterMode == rw::Texture::NEAREST)
    {
        pTexture->setFilter(rw::Texture::LINEAR);
    }
    else if (texFilterMode == rw::Texture::MIPNEAREST)
    {
        pTexture->setFilter(rw::Texture::MIPLINEAR);
    }

    if (anisotropySupported)
    {
        if (pTexture->getMaxAnisotropy() >= 1 && g_fx.GetFxQuality() >= FX_QUALITY_HIGH)
        {
            pTexture->setMaxAnisotropy(rw::getMaxSupportedMaxAnisotropy());
        }
    }

    return pTexture;
}

rw::TexDictionary* RwTexDictionaryGtaStreamRead(rw::Stream* pStream)
{
    uint32 size, version;
    rwStreamTexDictionary binTexDict;
    rw::TexDictionary* texDict;

    if (!rw::findChunk(pStream, rw::ID_STRUCT, &size, &version))
    {
        return NULL;
    }

    if (pStream->read8(&binTexDict, size) != size)
    {
        return NULL;
    }

    texDict = rw::TexDictionary::create();
    if (!texDict)
    {
        return NULL;
    }

    while (binTexDict.numTextures--)
    {
        rw::Texture* pTexture = RwTextureGtaStreamRead(pStream);

        if (!pTexture)
        {
            FORLIST(lnk, texDict->textures) if (!destroyTexture(rw::Texture::fromDict(lnk), NULL)) break;
            texDict->destroy();
            return NULL;
        }

        // rw's RwTexDictionaryAddTexture adds at the head (librw's add appends)
        texDict->addFront(pTexture);
    }

    return texDict;
}

rw::TexDictionary* RwTexDictionaryGtaStreamRead1(rw::Stream* pStream)
{
    uint32 size, version;
    rwStreamTexDictionary binTexDict;
    rw::TexDictionary* texDict;

    numberTextures = 0;

    if (!rw::findChunk(pStream, rw::ID_STRUCT, &size, &version))
    {
        return NULL;
    }

    if (pStream->read8(&binTexDict, size) != size)
    {
        return NULL;
    }

    texDict = rw::TexDictionary::create();
    if (!texDict)
    {
        return NULL;
    }

    numberTextures = binTexDict.numTextures / 2;

    while (binTexDict.numTextures > numberTextures)
    {
        rw::Texture* pTexture = RwTextureGtaStreamRead(pStream);

        if (!pTexture)
        {
            FORLIST(lnk, texDict->textures) if (!destroyTexture(rw::Texture::fromDict(lnk), NULL)) break;
            texDict->destroy();
            return NULL;
        }

        texDict->addFront(pTexture);
        binTexDict.numTextures--;
    }

    numberTextures = binTexDict.numTextures;
    streamPosition = pStream->tell();

    return texDict;
}

rw::TexDictionary* RwTexDictionaryGtaStreamRead2(rw::Stream* pStream, rw::TexDictionary* texDict)
{
    pStream->seek(streamPosition - pStream->tell());

    while (numberTextures--)
    {
        rw::Texture* pTexture = RwTextureGtaStreamRead(pStream);

        if (!pTexture)
        {
            FORLIST(lnk, texDict->textures) if (!destroyTexture(rw::Texture::fromDict(lnk), NULL)) break;
            texDict->destroy();
            return NULL;
        }

        texDict->addFront(pTexture);
    }

    return texDict;
}

// PC's calls MessageLoop first, and its scales multiply by the screen size over 640 or 448 (Android's divide first and
// multiply after, which cl folds into one constant)
void ConvertingTexturesScreen(uint32 num, uint32 total, const char* pMsg)
{
    float y = 80.0f; // unused: libGTASA's DWARF (439, its location list holds 80.0f)

    MessageLoop();

    if (DoRWStuffStartOfFrame(0, 0, 0, 0, 0, 0, 255))
    {
        CFont::InitPerFrame();
        DefinedState2d();

        CLoadingScreen::RenderSplash();

        // the loading bar and its message keep their aspect, centred on the screen
        CSprite2d::DrawRect(CRect(ScreenCentreX(200.0f), ScreenCentreY(240.0f), ScreenCentreX(440.0f), ScreenCentreY(248.0f)), CRGBA(64, 64, 64, 255));

        float barSize = (float)num / (float)total;

        CSprite2d::DrawRect(CRect(ScreenCentreX(200.0f), ScreenCentreY(240.0f), ScreenCentreX(200.0f + barSize * 240.0f), ScreenCentreY(248.0f)), CRGBA(255, 217, 106, 255));
        CSprite2d::DrawRect(CRect(ScreenCentreX(120.0f), ScreenCentreY(150.0f), ScreenCentreX(DEFAULT_SCREEN_WIDTH - 120.0f), ScreenCentreY(DEFAULT_SCREEN_HEIGHT - 220.0f)),
                            CRGBA(50, 50, 50, 210));

        CFont::SetBackground(false, false);
        CFont::SetProportional(true);
        CFont::SetScale(ScreenSizeX(0.45f), ScreenSizeY(0.7f));
        CFont::SetWrapx(ScreenCentreX(DEFAULT_SCREEN_WIDTH - 170.0f));
        CFont::SetOrientation(FO_LEFT);
        CFont::SetColor(CRGBA(255, 217, 106, 255));
        CFont::SetFontStyle(FO_FONT_STYLE_STANDARD);

        CFont::PrintString(ScreenCentreX(170.0f), ScreenCentreY(160.0f), TheText.Get(pMsg));

        RenderFontBuffer();
        DoRWStuffEndOfFrame();
    }
}

void DealWithTxdWriteError(uint32 num, uint32 total, const char* pError)
{
    while (!RsGlobal.quit)
    {
        ConvertingTexturesScreen(num, total, pError);
        CPad::UpdatePads();

        if (CPad::GetPad(0)->GetEscapeJustDown())
            break;
    }

    RsGlobal.quit = FALSE;
    LoadingScreen(NULL, NULL, NULL);
    RsGlobal.quit = TRUE;
}
