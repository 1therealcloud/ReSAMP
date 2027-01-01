#include "EtcCache.h"

#include "../../Core/FileMgr.h"
#include "../../Core/Log.h"
#include "../../Core/Platform/platform.h"

// zstd's own, its dll doesn't export it
#define XXH_INLINE_ALL
#include <common/xxhash.h>
#include <mutex>
#include <unordered_map>

#include <stdio.h>

#define CACHE_ID 0x43544552            // RETC
// to be raised when the converter makes something else, the old file is dropped then
#define CACHE_VERSION 1
// a fuller file gets nothing more, and is begun anew at the next start
#define CACHE_MAX_SIZE (256 * 1024 * 1024)

struct SCacheHeader
{
    uint32 id;
    uint32 version;
};

// before each texture's blocks
struct SCacheEntry
{
    uint64 key;
    uint64 hash;            // the blocks', the game may be killed while it writes them
    uint32 size;
    uint32 reserved;
};

static FILE* s_pFile = NULL;
static bool s_bOpened = false;
static uint32 s_nEnd = 0;
// where the entries are in the file
static std::unordered_map<uint64, uint32> s_entries;
// the streaming's thread and the game's
static std::mutex s_lock;

static void ReadEntries()
{
    SCacheHeader header;
    if (fseek(s_pFile, 0, SEEK_END) != 0)
        return;
    const long fileSize = ftell(s_pFile);
    rewind(s_pFile);
    if (fileSize < (long)sizeof(header) || fileSize > CACHE_MAX_SIZE || fread(&header, sizeof(header), 1, s_pFile) != 1 || header.id != CACHE_ID || header.version != CACHE_VERSION)
        return;

    s_nEnd = sizeof(header);
    SCacheEntry entry;
    while (fseek(s_pFile, s_nEnd, SEEK_SET) == 0 && fread(&entry, sizeof(entry), 1, s_pFile) == 1 && entry.size <= (uint32)fileSize - s_nEnd - sizeof(entry))
    {
        s_entries[entry.key] = s_nEnd;
        s_nEnd += sizeof(entry) + entry.size;
    }
}

static bool OpenCache()
{
    if (s_bOpened)
        return s_pFile != NULL;
    s_bOpened = true;

    const std::string path = CFileMgr::GetCacheDirectory() + PATH_SEPARATOR_STRING + "textures.bin";
    s_pFile = fopen(path.c_str(), "r+b");
    if (s_pFile)
        ReadEntries();
    if (s_nEnd == 0)
    {
        if (s_pFile)
            fclose(s_pFile);
        s_pFile = fopen(path.c_str(), "w+b");
        const SCacheHeader header = {CACHE_ID, CACHE_VERSION};
        if (s_pFile && fwrite(&header, sizeof(header), 1, s_pFile) != 1)
        {
            fclose(s_pFile);
            s_pFile = NULL;
        }
        s_nEnd = sizeof(header);
    }
    if (!s_pFile)
        CLog::Print("~ textures' cache couldn't be opened: %s", path.c_str());
    else
        CLog::Print("* textures' cache: %d, %.1f MB", (int32)s_entries.size(), s_nEnd / 1048576.0f);
    return s_pFile != NULL;
}

bool ReadEtcCache(uint64 key, uint8* pDst, uint32 size)
{
    std::lock_guard<std::mutex> lock(s_lock);
    if (!OpenCache())
        return false;
    const auto it = s_entries.find(key);
    if (it == s_entries.end())
        return false;

    SCacheEntry entry;
    if (fseek(s_pFile, it->second, SEEK_SET) == 0 && fread(&entry, sizeof(entry), 1, s_pFile) == 1 && entry.key == key && entry.size == size &&
        fread(pDst, 1, size, s_pFile) == size && XXH64(pDst, size, 0) == entry.hash)
        return true;
    s_entries.erase(it);
    return false;
}

void AddToEtcCache(uint64 key, const uint8* pSrc, uint32 size)
{
    std::lock_guard<std::mutex> lock(s_lock);
    const SCacheEntry entry = {key, XXH64(pSrc, size, 0), size, 0};
    if (!OpenCache() || s_nEnd + sizeof(entry) + size > CACHE_MAX_SIZE)
        return;
    // flushed: the system ends the game without a word, what's in the buffer would be lost
    if (fseek(s_pFile, s_nEnd, SEEK_SET) != 0 || fwrite(&entry, sizeof(entry), 1, s_pFile) != 1 || fwrite(pSrc, 1, size, s_pFile) != size || fflush(s_pFile) != 0)
    {
        // no space left, most likely
        fclose(s_pFile);
        s_pFile = NULL;
        return;
    }
    s_entries[key] = s_nEnd;
    s_nEnd += sizeof(entry) + size;
}
