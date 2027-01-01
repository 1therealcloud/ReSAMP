#include "MobileTextures.h"

#include "../../Core/FileMgr.h"
#include "../../Core/KeyGen.h"
#include "../../Core/Log.h"
#include "../../Core/Platform/platform.h"
#include "RenderEnv.h"
#include "TxdLoad.h"

#include <SDL3/SDL.h>
#include <mutex>
#include <unordered_map>

#include <string>
#include <vector>

#define NO_OFFSET 0xFFFFFFFF
#define NUM_MAX_LEVELS 16

// gl's names, as the files have them
enum
{
    FORMAT_RGBA8888 = 0x1401,
    FORMAT_L8 = 0x1909,
    FORMAT_LA88 = 0x190A,
    FORMAT_RGBA4444 = 0x8033,
    FORMAT_RGBA5551 = 0x8034,
    FORMAT_RGB565 = 0x8363,
    FORMAT_DXT1 = 0x83F0,
    FORMAT_DXT1A = 0x83F1,
    FORMAT_DXT3 = 0x83F2,
    FORMAT_DXT5 = 0x83F3,
    FORMAT_ETC1 = 0x8D64
};

struct STextureHeader
{
    uint16 hash;
    uint16 format;
    uint16 width;
    uint16 height;            // the top bit is set if it has all its levels
    uint32 size;              // of the data with the marker
    uint32 marker;            // the byte a run of blocks starts with, 0 if nothing's packed
};
VALIDATE_SIZE(STextureHeader, 16);

struct SEntry
{
    uint32 offset;
    uint32 nameKey;
    uint32 affiliate;            // another texture's name key, it's the same as that one
    bool hasSibling;             // "name_txd" is that txd's
    std::string name;
};

struct SDatabase
{
    const char* pName;
    SDL_IOStream* pData;
    int64 dataSize;
    std::mutex lock;            // for pData's position
    std::vector<SEntry> entries;
    std::unordered_map<uint32, uint32> byName;            // the entries by their upper case names' keys
};

enum
{
    DB_GTA3,
    DB_GTA_INT,
    DB_TXD,
    DB_MOBILE,
    DB_PLAYER,
    DB_MENU,
    NUM_DBS
};
static SDatabase s_databases[NUM_DBS] = {{"gta3"}, {"gta_int"}, {"txd"}, {"mobile"}, {"player"}, {"menu"}};
#define NUM_NAMED_DBS 4            // that are looked in by a texture's name
static const int32 s_worldOrder[NUM_NAMED_DBS] = {DB_GTA3, DB_GTA_INT, DB_TXD, DB_MOBILE};
static const int32 s_interfaceOrder[NUM_NAMED_DBS] = {DB_TXD, DB_MOBILE, DB_GTA3, DB_GTA_INT};
// player's entries by their txds' keys: they're "txd_texture"
static std::unordered_multimap<uint32, uint32> s_clothes;
static bool s_bActive;
static thread_local uint32 s_loadedSize;

static uint32 AppendUppercaseToKey(uint32 key, const char* pString)
{
    char upper[2] = {};
    while (*pString)
    {
        upper[0] = AsciiToUpper(*pString++);
        key = CKeyGen::AppendStringToKey(key, upper);
    }
    return key;
}

static uint32 GetNumber(const std::string& line, const char* pField)
{
    const size_t start = line.find(pField);
    return start == std::string::npos ? 0 : (uint32)atoi(line.c_str() + start + strlen(pField));
}

static void ReadEntries(SDatabase& db, FILE* fid)
{
    char buffer[512];
    while (CFileMgr::ReadLine(fid, buffer, sizeof(buffer)))
    {
        const std::string line = buffer;
        const size_t end = line.find('"', 1);
        // the first line is the category
        if (line[0] != '"' || end == std::string::npos)
            continue;

        SEntry entry = {};
        entry.offset = NO_OFFSET;
        entry.name = line.substr(1, end - 1);
        entry.nameKey = CKeyGen::GetUppercaseKey(entry.name.c_str());
        entry.hasSibling = GetNumber(line, " hassibling=") != 0;
        const size_t affiliate = line.find("affiliate=", end);
        if (affiliate != std::string::npos)
            entry.affiliate = CKeyGen::GetUppercaseKey(line.substr(affiliate + 10, line.find_first_of("\" \n", affiliate) - affiliate - 10).c_str());
        db.byName.emplace(entry.nameKey, (uint32)db.entries.size());
        db.entries.push_back(entry);
    }
}

static bool OpenDatabase(SDatabase& db, const char* pExtension)
{
    char path[64], resolved[MAX_RESOLVED_PATH];
    StrPrintf(path, "texdb\\%s\\%s.%s.toc", db.pName, db.pName, pExtension);
    FILE* fid = CFileMgr::OpenFile(path, "rb", true);
    if (!fid)
        return false;
    // the .dat's size, then where each entry is
    std::vector<uint32> offsets(db.entries.size() + 1);
    const bool bRead = CFileMgr::Read(fid, (char*)offsets.data(), (int32)(offsets.size() * sizeof(uint32))) == (int32)(offsets.size() * sizeof(uint32));
    CFileMgr::CloseFile(fid);

    StrPrintf(path, "texdb\\%s\\%s.%s.dat", db.pName, db.pName, pExtension);
    db.pData = bRead ? SDL_IOFromFile(ResolveGamePath(path, resolved, sizeof(resolved)), "rb") : NULL;
    if (!db.pData)
    {
        CFileMgr::LogError("texture database couldn't be read: %s", path);
        return false;
    }
    db.dataSize = SDL_GetIOSize(db.pData);
    for (size_t i = 0; i < db.entries.size(); i++)
        db.entries[i].offset = offsets[i + 1];
    CLog::Print("* textures: %s, %u", path, (unsigned)db.entries.size());
    return true;
}

void CMobileTextures::Initialise()
{
    Shutdown();
    // the pc's images come first, they have their txds
    if (!PathExists("texdb\\gta3.img") || PathExists("models\\gta3.img") || PathExists("models\\gta3.img.zst"))
        return;

    for (SDatabase& db : s_databases)
    {
        char path[64];
        StrPrintf(path, "texdb\\%s\\%s.txt", db.pName, db.pName);
        FILE* fid = CFileMgr::OpenFile(path, "r");
        if (!fid)
            continue;
        ReadEntries(db, fid);
        CFileMgr::CloseFile(fid);

        // what the card reads itself comes first, it reads either only on some. dxt's can be unpacked without it
        const bool bDxt = rw::vk::vkCaps.dxtSupported != 0;
        const char* extensions[] = {bDxt ? "dxt" : "etc", bDxt ? "etc" : "dxt", "pvr"};
        for (const char* pExtension : extensions)
        {
            if (OpenDatabase(db, pExtension))
                break;
        }
        if (!db.pData)
            CFileMgr::LogError("no texture database: %s", db.pName);
    }

    const std::vector<SEntry>& clothes = s_databases[DB_PLAYER].entries;
    for (uint32 i = 0; i < clothes.size(); i++)
    {
        // either name can have underscores
        const std::string& name = clothes[i].name;
        for (size_t end = name.find('_'); end != std::string::npos; end = name.find('_', end + 1))
            s_clothes.emplace(CKeyGen::GetUppercaseKey(name.substr(0, end).c_str()), i);
    }
    s_bActive = s_databases[DB_GTA3].pData != NULL;
}

void CMobileTextures::Shutdown()
{
    for (SDatabase& db : s_databases)
    {
        if (db.pData)
            SDL_CloseIO(db.pData);
        db.pData = NULL;
        db.entries.clear();
        db.byName.clear();
    }
    s_clothes.clear();
    s_bActive = false;
}

bool CMobileTextures::IsActive()
{
    return s_bActive;
}

uint32 CMobileTextures::TakeLoadedSize()
{
    const uint32 size = s_loadedSize;
    s_loadedSize = 0;
    return size;
}

static uint32 GetBlockSize(uint32 format)
{
    switch (format)
    {
        case FORMAT_DXT1:
        case FORMAT_DXT1A:
        case FORMAT_ETC1:
            return 8;
        case FORMAT_DXT3:
        case FORMAT_DXT5:
            return 16;
    }
    return 0;
}

// 0 if it isn't one of them
static uint32 GetPixelSize(uint32 format)
{
    switch (format)
    {
        case FORMAT_RGBA8888:
            return 4;
        case FORMAT_LA88:
        case FORMAT_RGBA4444:
        case FORMAT_RGBA5551:
        case FORMAT_RGB565:
            return 2;
        case FORMAT_L8:
            return 1;
    }
    return 0;
}

static uint32 GetLevelSize(uint32 format, uint32 width, uint32 height)
{
    if (const uint32 blockSize = GetBlockSize(format))
        return (width + 3) / 4 * ((height + 3) / 4) * blockSize;
    return width * height * GetPixelSize(format);
}

// a run is the marker, the count and what's repeated. the rest are plain pieces, the last can be cut short
static bool Unpack(const uint8* pSrc, uint32 srcSize, uint8 marker, uint32 pieceSize, std::vector<uint8>& dst)
{
    uint32 in = 0, out = 0;
    const uint32 dstSize = (uint32)dst.size();
    while (out < dstSize && in < srcSize)
    {
        uint32 count = 1;
        if (pSrc[in] == marker)
        {
            if (srcSize - in < 2)
                return false;
            count = pSrc[in + 1];
            in += 2;
        }
        const uint32 size = MIN(pieceSize, srcSize - in);
        for (uint32 i = 0; i < count && out < dstSize; i++)
        {
            memcpy(&dst[out], pSrc + in, MIN(size, dstSize - out));
            out += size;
        }
        in += size;
    }
    return out >= dstSize;
}

static bool ReadPixels(SDatabase& db, const SEntry& entry, STextureHeader& header, uint32& numLevels, std::vector<uint8>& pixels)
{
    std::vector<uint8> data;
    {
        std::lock_guard<std::mutex> lock(db.lock);
        if (SDL_SeekIO(db.pData, entry.offset, SDL_IO_SEEK_SET) < 0 || SDL_ReadIO(db.pData, &header, sizeof(header)) != sizeof(header) || header.size < 4 ||
            header.size > db.dataSize)
            return false;
        data.resize(header.size - 4);
        if (SDL_ReadIO(db.pData, data.data(), data.size()) != data.size())
            return false;
    }

    const bool bLevels = (header.height & 0x8000) != 0;
    header.height &= 0x7FFF;
    if (!header.width || !header.height || (!GetBlockSize(header.format) && !GetPixelSize(header.format)))
        return false;

    uint32 size = 0;
    numLevels = 0;
    for (uint32 width = header.width, height = header.height;; width = MAX(width / 2, 1u), height = MAX(height / 2, 1u))
    {
        size += GetLevelSize(header.format, width, height);
        numLevels++;
        if (!bLevels || (width == 1 && height == 1))
            break;
    }
    if (numLevels > NUM_MAX_LEVELS)
        return false;

    if (!header.marker)
    {
        pixels.swap(data);
        return pixels.size() >= size;
    }
    pixels.resize(size);
    const uint32 blockSize = GetBlockSize(header.format);
    return Unpack(data.data(), (uint32)data.size(), (uint8)header.marker, blockSize ? blockSize : 4, pixels);
}

static void GetPixel(uint32 format, const uint8* pSrc, uint8* pDst)
{
    const uint32 value = GetPixelSize(format) == 2 ? pSrc[0] | pSrc[1] << 8 : 0;
    switch (format)
    {
        case FORMAT_RGBA8888:
            memcpy(pDst, pSrc, 4);
            break;
        case FORMAT_L8:
            pDst[0] = pDst[1] = pDst[2] = pSrc[0];
            pDst[3] = 255;
            break;
        case FORMAT_LA88:
            pDst[0] = pDst[1] = pDst[2] = pSrc[0];
            pDst[3] = pSrc[1];
            break;
        case FORMAT_RGBA4444:
            pDst[0] = (value >> 12) * 17;
            pDst[1] = (value >> 8 & 15) * 17;
            pDst[2] = (value >> 4 & 15) * 17;
            pDst[3] = (value & 15) * 17;
            break;
        case FORMAT_RGBA5551:
            pDst[0] = (value >> 11) * 255 / 31;
            pDst[1] = (value >> 6 & 31) * 255 / 31;
            pDst[2] = (value >> 1 & 31) * 255 / 31;
            pDst[3] = value & 1 ? 255 : 0;
            break;
        case FORMAT_RGB565:
            pDst[0] = (value >> 11) * 255 / 31;
            pDst[1] = (value >> 5 & 63) * 255 / 63;
            pDst[2] = (value & 31) * 255 / 31;
            pDst[3] = 255;
            break;
    }
}

// an etc1 block upside down. rows is how many of its four are the picture's
static void FlipEtcBlock(uint8* pDst, const uint8* pSrc, uint32 rows)
{
    memcpy(pDst, pSrc, 4);
    // the halves are one above the other: they change places, with their colours
    if (pSrc[3] & 1 && rows == 4)
    {
        for (int32 i = 0; i < 3; i++)
        {
            if (pSrc[3] & 2)
            {
                // the second's is the first's and a difference of -4 to 3. 4 comes out as 3, that's 8 of 255 off
                const int32 base = pSrc[i] >> 3;
                const int32 difference = (pSrc[i] & 7) >= 4 ? (pSrc[i] & 7) - 8 : pSrc[i] & 7;
                pDst[i] = (uint8)((base + difference) << 3 | (MIN(-difference, 3) & 7));
            }
            else
                pDst[i] = (uint8)(pSrc[i] << 4 | pSrc[i] >> 4);
        }
        pDst[3] = (uint8)((pSrc[3] >> 2 & 7) << 5 | (pSrc[3] >> 5) << 2 | (pSrc[3] & 3));
    }
    // two bits a pixel, in two halves with a nibble for each column
    for (int32 i = 4; i < 8; i++)
    {
        uint32 flipped = 0;
        for (uint32 y = 0; y < 4; y++)
        {
            const uint32 from = y < rows ? rows - 1 - y : y;
            flipped |= (pSrc[i] >> from & 0x11) << y;
        }
        pDst[i] = (uint8)flipped;
    }
}

static void FlipEtc(uint8* pDst, const uint8* pSrc, uint32 width, uint32 height)
{
    const uint32 across = (width + 3) / 4, down = (height + 3) / 4;
    for (uint32 y = 0; y < down; y++)
    {
        for (uint32 x = 0; x < across; x++)
            FlipEtcBlock(pDst + ((down - 1 - y) * across + x) * 8, pSrc + (y * across + x) * 8, MIN(height, 4u));
    }
}

static int32 GetDxt(uint32 format)
{
    return format == FORMAT_DXT1 || format == FORMAT_DXT1A ? 1 : format == FORMAT_DXT3 ? 3 : format == FORMAT_DXT5 ? 5 : 0;
}

static rw::Raster* MakeCompressed(const STextureHeader& header, uint32 numLevels, const uint8* pPixels)
{
    using rw::Raster;

    const int32 dxt = GetDxt(header.format);
    const bool bAlpha = dxt && header.format != FORMAT_DXT1;
    const int32 format = (bAlpha ? Raster::C8888 : Raster::C565) | (numLevels > 1 ? Raster::MIPMAP : 0);
    Raster* pRaster = Raster::create(header.width, header.height, 16, format | Raster::TEXTURE | Raster::DONTALLOCATE);
    if (!pRaster)
        return NULL;
    if (dxt)
        rw::vk::allocateDXT(pRaster, dxt, numLevels, bAlpha);
    else
        rw::vk::allocateETC(pRaster, numLevels, false);
    if (bAlpha)
        rw::vk::setSolidAlpha(pRaster, IsDxtAlphaSolid(dxt, pPixels, GetLevelSize(header.format, header.width, header.height) / GetBlockSize(header.format)));

    for (uint32 i = 0; i < numLevels; i++)
    {
        // the lock gives the raster this level's size
        uint8* pDst = pRaster->lock(i, Raster::LOCKWRITE | Raster::LOCKNOFETCH);
        const uint32 width = pRaster->width, height = pRaster->height;
        if (dxt)
            rw::flipDXT(dxt, pDst, (uint8*)pPixels, width, height);
        else
            FlipEtc(pDst, pPixels, width, height);
        pRaster->unlock(i);
        pPixels += GetLevelSize(header.format, width, height);
    }
    return pRaster;
}

// 0 if it has to be unpacked
static int32 Get16BitFormat(uint32 format)
{
    switch (format)
    {
        case FORMAT_RGBA4444:
            return rw::Raster::C4444;
        case FORMAT_RGBA5551:
            return rw::Raster::C1555;
        case FORMAT_RGB565:
            return rw::Raster::C565;
    }
    return 0;
}

// optimisation: kept at 16 bits, the trees and the fences are read over and over
static rw::Raster* Make16Bit(const STextureHeader& header, uint32 numLevels, const uint8* pPixels)
{
    using rw::Raster;

    const int32 format = Get16BitFormat(header.format);
    Raster* pRaster = Raster::create(header.width, header.height, 16, format | (numLevels > 1 ? Raster::MIPMAP : 0) | Raster::TEXTURE | Raster::DONTALLOCATE);
    if (!pRaster)
        return NULL;

    const uint32 alphaMask = format == Raster::C4444 ? 15 : format == Raster::C1555 ? 1 : 0;
    uint32 allAlpha = alphaMask;
    for (uint32 i = 0; i < (uint32)header.width * header.height; i++)
        allAlpha &= pPixels[i * 2];
    // one that's opaque everywhere is drawn as opaque
    const bool bAlpha = allAlpha != alphaMask;
    rw::vk::allocate16(pRaster, numLevels, bAlpha);
    rw::vk::setSolidAlpha(pRaster, bAlpha && allAlpha & 8);

    for (uint32 i = 0; i < numLevels; i++)
    {
        // the lock gives the raster this level's size
        uint8* pDst = pRaster->lock(i, Raster::LOCKWRITE | Raster::LOCKNOFETCH);
        const uint32 width = pRaster->width, height = pRaster->height;
        for (uint32 y = 0; y < height; y++)
        {
            // the last row first, as librw has them
            const uint8* pRow = pPixels + (size_t)(height - 1 - y) * width * 2;
            uint16* pDstRow = (uint16*)(pDst + (size_t)y * pRaster->stride);
            for (uint32 x = 0; x < width; x++)
            {
                const uint32 value = pRow[x * 2] | pRow[x * 2 + 1] << 8;
                if (format == Raster::C4444)
                    pDstRow[x] = (uint16)((value & 0x0F0F) | (value >> 8 & 0xF0) | (value & 0xF0) << 8);
                else if (format == Raster::C1555)
                    pDstRow[x] = (uint16)(value >> 1 | value << 15);
                else
                    pDstRow[x] = (uint16)value;
            }
        }
        pRaster->unlock(i);
        pPixels += GetLevelSize(header.format, width, height);
    }
    return pRaster;
}

static void UnpackLevel(uint32 format, const uint8* pSrc, uint32 width, uint32 height, std::vector<uint8>& dst)
{
    dst.resize((size_t)width * height * 4);
    if (const int32 dxt = GetDxt(format))
    {
        // the blocks cover at least 4x4
        const uint32 blocksWidth = (width + 3) & ~3u, blocksHeight = (height + 3) & ~3u;
        rw::Image* pImage = rw::Image::create(blocksWidth, blocksHeight, 32);
        pImage->allocate();
        pImage->setPixelsDXT(dxt, (uint8*)pSrc);
        for (uint32 y = 0; y < height; y++)
            memcpy(&dst[(size_t)y * width * 4], pImage->pixels + y * pImage->stride, width * 4);
        pImage->destroy();
        for (size_t i = 3; format == FORMAT_DXT1 && i < dst.size(); i += 4)
            dst[i] = 255;
        return;
    }
    for (uint32 i = 0; i < width * height; i++)
        GetPixel(format, pSrc + i * GetPixelSize(format), &dst[i * 4]);
}

static rw::Raster* MakeUncompressed(const STextureHeader& header, uint32 numLevels, const uint8* pPixels)
{
    using rw::Raster;

    rw::Raster* pRaster = NULL;
    std::vector<uint8> level;
    for (uint32 i = 0, width = header.width, height = header.height; i < numLevels; i++, width = MAX(width / 2, 1u), height = MAX(height / 2, 1u))
    {
        UnpackLevel(header.format, pPixels, width, height, level);
        pPixels += GetLevelSize(header.format, width, height);
        if (i == 0)
        {
            // one that's opaque everywhere is drawn as opaque
            uint8 allAlpha = 255;
            for (size_t j = 3; j < level.size(); j += 4)
                allAlpha &= level[j];
            const bool bAlpha = allAlpha != 255;
            pRaster = Raster::create(width, height, bAlpha ? 32 : 24, (bAlpha ? Raster::C8888 : Raster::C888) | (numLevels > 1 ? Raster::MIPMAP : 0) | Raster::TEXTURE);
            if (!pRaster)
                return NULL;
            rw::vk::setSolidAlpha(pRaster, bAlpha && allAlpha >> 7);
        }
        // the last row first, as librw has them
        uint8* pDst = pRaster->lock(i, Raster::LOCKWRITE | Raster::LOCKNOFETCH);
        for (uint32 y = 0; y < height; y++)
            memcpy(pDst + (size_t)y * pRaster->stride, &level[(size_t)(height - 1 - y) * width * 4], width * 4);
        pRaster->unlock(i);
    }
    return pRaster;
}

static const SEntry* FindEntry(const SDatabase& db, uint32 key)
{
    auto it = db.byName.find(key);
    return db.pData && it != db.byName.end() ? &db.entries[it->second] : NULL;
}

static rw::Texture* LoadEntry(int32 dbIndex, const SEntry* pEntry, const char* pName)
{
    SDatabase& db = s_databases[dbIndex];
    for (int32 i = 0; i < 4 && pEntry && pEntry->affiliate; i++)
        pEntry = FindEntry(db, pEntry->affiliate);
    if (!pEntry || pEntry->offset == NO_OFFSET)
        return NULL;

    rw::Texture* pTexture = rw::Texture::create(NULL);
    if (!pTexture)
        return NULL;
    // as nearly all the pc's txds have them
    pTexture->filterAddressing = (rw::Texture::WRAP << 12) | (rw::Texture::WRAP << 8) | rw::Texture::MIPLINEAR;
    strncpy(pTexture->name, pName, sizeof(pTexture->name) - 1);

    // hashes of the txds' pixels are the other keys, they have the upper half too
    const uint64 key = (uint64)(dbIndex + 1) << 32 | pEntry->offset;
    if (ShareRaster(pTexture, key))
        return pTexture;

    STextureHeader header;
    uint32 numLevels;
    std::vector<uint8> pixels;
    if (ReadPixels(db, *pEntry, header, numLevels, pixels))
    {
        const bool bCompressed = header.format == FORMAT_ETC1 ? rw::vk::vkCaps.etcSupported : GetDxt(header.format) && rw::vk::vkCaps.dxtSupported;
        const bool b16Bit = Get16BitFormat(header.format) != 0;
        if (bCompressed)
            pTexture->raster = MakeCompressed(header, numLevels, pixels.data());
        else if (b16Bit)
            pTexture->raster = Make16Bit(header, numLevels, pixels.data());
        else if (header.format != FORMAT_ETC1)
            pTexture->raster = MakeUncompressed(header, numLevels, pixels.data());
        const uint32 size = bCompressed || b16Bit ? GetLevelSize(header.format, header.width, header.height) : header.width * header.height * 4;
        s_loadedSize += numLevels > 1 ? size + size / 3 : size;
    }
    if (!pTexture->raster)
    {
        CFileMgr::LogError("texture couldn't be read: %s in texdb\\%s", pEntry->name.c_str(), db.pName);
        pTexture->destroy();
        return NULL;
    }
    AddSharedRaster(pTexture->raster, key);
    return pTexture;
}

// the menu's few that aren't in the databases
static rw::Texture* LoadBitmap(const char* pName)
{
    char path[64], resolved[MAX_RESOLVED_PATH];
    StrPrintf(path, "textures\\frontend\\%s.bmp", pName);
    if (strlen(pName) >= 32 || !PathExists(path))
        return NULL;
    rw::Image* pImage = rw::readBMP(ResolveGamePath(path, resolved, sizeof(resolved)));
    if (!pImage)
        return NULL;
    rw::Raster* pRaster = rw::Raster::createFromImage(pImage);
    pImage->destroy();
    rw::Texture* pTexture = pRaster ? rw::Texture::create(pRaster) : NULL;
    if (!pTexture)
        return NULL;
    pTexture->setFilter(rw::Texture::LINEAR);
    strncpy(pTexture->name, pName, sizeof(pTexture->name) - 1);
    return pTexture;
}

rw::Texture* CMobileTextures::Load(const char* pName, const char* pTxdName, bool bInterface)
{
    if (!s_bActive || !*pName)
        return NULL;

    const uint32 key = CKeyGen::GetUppercaseKey(pName);
    const int32* pOrder = bInterface ? s_interfaceOrder : s_worldOrder;
    for (int32 i = 0; i < NUM_NAMED_DBS; i++)
    {
        const SEntry* pEntry = FindEntry(s_databases[pOrder[i]], key);
        if (!pEntry)
            continue;
        if (pEntry->hasSibling && pTxdName)
        {
            const uint32 siblingKey = AppendUppercaseToKey(CKeyGen::AppendStringToKey(key, "_"), pTxdName);
            for (int32 j = 0; j < NUM_NAMED_DBS; j++)
            {
                if (const SEntry* pSibling = FindEntry(s_databases[pOrder[j]], siblingKey))
                    return LoadEntry(pOrder[j], pSibling, pName);
            }
        }
        return LoadEntry(pOrder[i], pEntry, pName);
    }
    return bInterface ? LoadBitmap(pName) : NULL;
}

rw::Texture* CMobileTextures::LoadControl(const char* pName)
{
    const SEntry* pEntry = s_bActive ? FindEntry(s_databases[DB_MOBILE], CKeyGen::GetUppercaseKey(pName)) : NULL;
    return pEntry ? LoadEntry(DB_MOBILE, pEntry, pName) : NULL;
}

rw::Texture* CMobileTextures::LoadMenuTexture(const char* pName)
{
    const SEntry* pEntry = s_bActive ? FindEntry(s_databases[DB_MENU], CKeyGen::GetUppercaseKey(pName)) : NULL;
    return pEntry ? LoadEntry(DB_MENU, pEntry, pName) : NULL;
}

rw::Texture* CMobileTextures::Load(uint32 nameKey)
{
    if (!s_bActive)
        return NULL;
    for (const int32 db : s_worldOrder)
    {
        if (const SEntry* pEntry = FindEntry(s_databases[db], nameKey))
            return LoadEntry(db, pEntry, pEntry->name.c_str());
    }
    return NULL;
}

struct SPaintJobs
{
    const char* pModel;
    char first, last;            // of the txds, their numbers
    const char* pTexture;
    char firstTexture;
};
static const SPaintJobs s_paintJobs[] = {
    {"blade", '1', '3', "blade92body256%c", 'a'},     {"broadway", '1', '2', "broadway92body256%c", 'a'}, {"camper", '1', '1', "camper%c", '1'},
    {"elegy", '1', '3', "elegy%cbody256", '1'},       {"flash", '1', '3', "flash%cbody256", '1'},         {"jester", '1', '3', "jester%cbody256", '1'},
    {"remingtn", '1', '3', "remington%cbody", '1'},   {"savanna", '1', '3', "savanna92body256%c", 'a'},   {"slamvan", '1', '3', "slamvan8bit256%c", '1'},
    {"stratum", '1', '3', "stratum%cbody256", '1'},   {"sultan", '1', '1', "sultan%cbody", '1'},          {"sultan", '2', '3', "sultan%cbody256", '2'},
    {"tornado", '1', '3', "tornado92body256%c", 'a'}, {"uranus", '1', '3', "uranus%cbody256", '1'},
};

const char* CMobileTextures::GetTxdTexture(const char* pTxdName, char* pBuffer, size_t size)
{
    if (!StrNICmp(pTxdName, "radar", 5) && isdigit((uint8)pTxdName[5]))
        return pTxdName;
    const size_t length = strlen(pTxdName);
    for (const SPaintJobs& jobs : s_paintJobs)
    {
        const char number = length ? pTxdName[length - 1] : '\0';
        if (strlen(jobs.pModel) != length - 1 || StrNICmp(pTxdName, jobs.pModel, length - 1) || number < jobs.first || number > jobs.last)
            continue;
        snprintf(pBuffer, size, jobs.pTexture, jobs.firstTexture + number - jobs.first);
        return pBuffer;
    }
    return NULL;
}

void CMobileTextures::ForAllTxds(void (*pAdd)(const char* pTxdName))
{
    char name[24];
    for (int32 i = 0; i < 144; i++)
    {
        StrPrintf(name, "radar%02d", i);
        pAdd(name);
    }
    for (const SPaintJobs& jobs : s_paintJobs)
    {
        for (char number = jobs.first; number <= jobs.last; number++)
        {
            StrPrintf(name, "%s%c", jobs.pModel, number);
            pAdd(name);
        }
    }
}

rw::Texture* CMobileTextures::LoadClothes(uint32 txdKey, const char* pName)
{
    if (!s_bActive)
        return NULL;
    const SDatabase& db = s_databases[DB_PLAYER];
    if (pName)
    {
        if (const SEntry* pEntry = FindEntry(db, AppendUppercaseToKey(CKeyGen::AppendStringToKey(txdKey, "_"), pName)))
            return LoadEntry(DB_PLAYER, pEntry, pName);
    }
    auto it = s_clothes.find(txdKey);
    return it != s_clothes.end() ? LoadEntry(DB_PLAYER, &db.entries[it->second], db.entries[it->second].name.c_str()) : NULL;
}
