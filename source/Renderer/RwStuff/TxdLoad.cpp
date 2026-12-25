#include "TxdLoad.h"

#include "../../Core/_types.h"
#include "RenderEnv.h"

#include <common/xxhash.h>
#include <unordered_map>

#define rwID_SHAREDRASTERPLUGIN 0x0253F203

typedef struct _rwStreamTexDictionary rwStreamTexDictionary;

struct _rwStreamTexDictionary
{
    uint16 numTextures; // 0x0
    uint16 deviceId;    // 0x2
};

// whether anisotropic filtering is supported
bool anisotropySupported = false;

static int32 numberTextures = -1;
static int32 streamPosition;

// the rasters of the loaded txds by their files' pixels: many txds have the same texture, it's in memory once
static std::unordered_map<uint64, rw::Raster*> s_sharedRasters;
static int32 s_sharedRasterOffset = -1;

// a raster's key in s_sharedRasters, 0 if it isn't there
static uint64& GetSharedRasterKey(void* pRaster)
{
    return *(uint64*)((uint8*)pRaster + s_sharedRasterOffset);
}

static void* SharedRasterConstructor(void* pRaster, int32 offset, int32 size)
{
    *(uint64*)((uint8*)pRaster + offset) = 0;
    return pRaster;
}

static void* SharedRasterDestructor(void* pRaster, int32 offset, int32 size)
{
    if (uint64 key = GetSharedRasterKey(pRaster))
        s_sharedRasters.erase(key);
    return pRaster;
}

static void* SharedRasterCopyConstructor(void* pDest, void* pSrc, int32 offset, int32 size)
{
    return SharedRasterConstructor(pDest, offset, size);
}

bool SharedRasterPluginAttach()
{
    s_sharedRasterOffset = rw::Raster::registerPlugin(sizeof(uint64), rwID_SHAREDRASTERPLUGIN, SharedRasterConstructor, SharedRasterDestructor, SharedRasterCopyConstructor);
    return s_sharedRasterOffset != -1;
}

// what the file has: the format, the sizes and the pixels of every level. 0 if it can't be read
static uint64 HashRaster(rw::Texture* pTexture)
{
    rw::Raster* pRaster = pTexture->raster;
    if (pRaster->platform != rw::PLATFORM_D3D8 && pRaster->platform != rw::PLATFORM_D3D9)
        return 0;

    const rw::d3d::D3dRaster* pD3dRaster = GETD3DRASTEREXT(pRaster);
    const int32 numLevels = pRaster->getNumLevels();
    // the filter and the addressing too: the renderer keeps the last sampler with the raster
    const uint32 header[] = {(uint32)pRaster->platform, (uint32)pRaster->format,    (uint32)pRaster->type, (uint32)pRaster->width,       (uint32)pRaster->height,
                             (uint32)pRaster->depth,    (uint32)pD3dRaster->format, (uint32)numLevels,     (uint32)pD3dRaster->hasAlpha, pTexture->filterAddressing};
    uint64 hash = XXH64(header, sizeof(header), 0);

    if (pRaster->format & (rw::Raster::PAL4 | rw::Raster::PAL8))
        hash = XXH64(pD3dRaster->palette, 4 * (pRaster->format & rw::Raster::PAL4 ? 32 : 256), hash);

    for (int32 i = 0; i < numLevels; i++)
    {
        const uint8* pPixels = pRaster->lock(i, rw::Raster::LOCKREAD);
        if (!pPixels)
            return 0;
        hash = XXH64(pPixels, rw::d3d::getLevelSize(pRaster, i), hash);
        pRaster->unlock(i);
    }
    return hash;
}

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

    pTexture = rw::Texture::streamReadNative(stream);
    if (!pTexture)
    {
        return NULL;
    }
    const uint64 key = HashRaster(pTexture);
    auto it = s_sharedRasters.find(key);
    if (key && it != s_sharedRasters.end())
    {
        pTexture->raster->destroy();
        pTexture->raster = it->second;
        pTexture->raster->addRef();
    }
    else
    {
        // the pc txds hold d3d rasters, which vulkan can't draw, so they're converted as they load
        pTexture->raster = rw::Raster::convertTexToCurrentPlatform(pTexture->raster);
        if (key && pTexture->raster->platform == rw::platform)
        {
            GetSharedRasterKey(pTexture->raster) = key;
            s_sharedRasters[key] = pTexture->raster;
        }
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
        if (pTexture->getMaxAnisotropy() >= 1 && g_renderSettings.bHighQuality)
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
