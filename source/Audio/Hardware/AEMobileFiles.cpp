#include "AEMobileFiles.h"

#include "../../Core/CdStream.h"
#include "../../Core/FileMgr.h"
#include "../../Core/Log.h"
#include "../../Core/Maths/Maths.h"
#include "../../Core/Platform/platform.h"

#include <atomic>
#include <condition_variable>
#include <dr_mp3.h>
#include <mutex>
#include <thread>
#include <tracy/Tracy.hpp>
#include <unordered_map>

#include <stdlib.h>
#include <string.h>
#include <string>

// samples the encoder put before the sound, the decoder leaves out its own
#define MP3_ENCODER_DELAY 576

struct SMobileSound
{
    uint32 offset;            // of the mp3 in the pack
    uint32 size;
};

struct SMobilePack
{
    std::string path;
    FILE* pFile;                                                // the reader's, once it's needed
    std::unordered_map<uint32, SMobileSound> sounds;            // by GetSoundKey
};

struct SMobileBank
{
    uint32 number;            // in its pack, from 1
    std::vector<tSound> sounds;
};

static std::vector<SMobilePack> s_packs;            // in PAKFILES.DAT's order
static std::vector<SMobileBank> s_banks;
static const tBankLookup* s_pLookup;

static std::thread s_reader;
static std::mutex s_readerMutex;
static std::condition_variable s_readerCondition;
static std::atomic<bool> s_bReading;
static bool s_bReadQueued;
static bool s_bReaderQuit;
static int16 s_readBank;
static uint32 s_readOffset;
static uint32 s_readSize;
static char* s_pReadDest;

static CAEMobileFiles s_mobileFiles;

// both from 1, as the pack's names have them
static uint32 GetSoundKey(uint32 bank, uint32 sound)
{
    return bank << 16 | sound;
}

void CAEMobileFiles::Initialise()
{
    if (!PathExists("AUDIO\\SFX\\GENRL.osw") || PathExists("AUDIO\\SFX\\GENRL"))
        return;
    if (g_pAEModFiles != &g_AENoModFiles)
        CLog::Print("~ audio: the mods' sounds don't work with the mobile game's");
    g_pAEModFiles = &s_mobileFiles;
}

// a count, then each file's offset, size and name with its length before it
static void LoadIndex(SMobilePack& pack)
{
    const std::string path = pack.path + ".idx";
    FILE* fid = CFileMgr::OpenFile(path.c_str(), "rb");
    if (!fid)
        return;
    std::vector<char> data(CFileMgr::GetTotalSize(fid));
    data.resize(CFileMgr::Read(fid, data.data(), (int32)data.size()));
    CFileMgr::CloseFile(fid);

    for (size_t at = sizeof(uint32); at + 10 <= data.size();)
    {
        SMobileSound sound;
        uint16 length;
        memcpy(&sound, &data[at], sizeof(sound));
        memcpy(&length, &data[at + 8], sizeof(length));
        at += 10;
        if (length > data.size() - at)
            break;
        // Bank_001/sound_001.mp3
        const std::string name(&data[at], length);
        const size_t number = name.rfind('_');
        if (name.size() > 5 && number != std::string::npos)
            pack.sounds[GetSoundKey(atoi(name.c_str() + 5), atoi(name.c_str() + number + 1))] = sound;
        at += length;
    }
}

void CAEMobileFiles::SetSfxPaks(const tSfxPackFile* pPaks, int16 NumPaks)
{
    s_packs.clear();
    s_packs.resize(NumPaks);
    for (int16 i = 0; i < NumPaks; i++)
    {
        s_packs[i].path = std::string("AUDIO\\SFX\\") + pPaks[i].BaseFilename + ".osw";
        s_packs[i].pFile = NULL;
        LoadIndex(s_packs[i]);
    }
}

// the first sound of a zip can have its local header before it
static uint32 SkipLocalHeader(const uint8* pData, uint32 size)
{
    if (size < 30 || memcmp(pData, "PK\3\4", 4) != 0)
        return 0;
    return 30 + (pData[26] | pData[27] << 8) + (pData[28] | pData[29] << 8);
}

static bool ReadSound(SMobilePack& pack, const SMobileSound& sound, std::vector<uint8>& data)
{
    if (!pack.pFile)
        pack.pFile = CFileMgr::OpenFile(pack.path.c_str(), "rb");
    if (!pack.pFile || sound.size < 4)
        return false;
    data.resize(sound.size);
    if (fseek(pack.pFile, (long)sound.offset, SEEK_SET) != 0 || fread(data.data(), 1, sound.size, pack.pFile) != sound.size)
        return false;
    const uint32 header = SkipLocalHeader(data.data(), sound.size);
    return !header || (fseek(pack.pFile, (long)(sound.offset + header), SEEK_SET) == 0 && fread(data.data(), 1, sound.size, pack.pFile) == sound.size);
}

// at the rate the bank has it at: the mp3s were made at the rates mp3 has
static void DecodeSound(const std::vector<uint8>& data, uint32 frequency, int16* pDest, uint32 numSamples)
{
    drmp3 mp3;
    if (!drmp3_init_memory(&mp3, data.data(), data.size(), NULL))
        return;

    const double step = frequency ? (double)mp3.sampleRate / frequency : 1.0;
    const uint32 numFrames = MP3_ENCODER_DELAY + (uint32)(numSamples * step) + 2;
    std::vector<int16> samples((size_t)numFrames * mp3.channels);
    drmp3_read_pcm_frames_s16(&mp3, numFrames, samples.data());

    for (uint32 i = 0; i < numSamples; i++)
    {
        const double at = MP3_ENCODER_DELAY + i * step;
        const uint32 frame = (uint32)at;
        const float left = samples[(size_t)frame * mp3.channels];
        const float right = samples[(size_t)(frame + 1) * mp3.channels];
        pDest[i] = (int16)(left + (right - left) * (float)(at - frame));
    }
    drmp3_uninit(&mp3);
}

static void ReadBankData(int16 bankId, uint32 offset, char* pDest, uint32 size)
{
    ZoneScopedN("mobile bank read");

    memset(pDest, 0, size);
    if (bankId < 0 || (size_t)bankId >= s_banks.size() || s_pLookup[bankId].PackFile >= s_packs.size())
        return;

    const SMobileBank& bank = s_banks[bankId];
    const uint32 end = offset + size;
    if (offset < sizeof(tBankHeader))
    {
        tBankHeader header = {};
        header.NumSounds = (int16)bank.sounds.size();
        memcpy(header.Sounds, bank.sounds.data(), bank.sounds.size() * sizeof(tSound));
        memcpy(pDest, (const char*)&header + offset, MIN(end, (uint32)sizeof(header)) - offset);
    }

    SMobilePack& pack = s_packs[s_pLookup[bankId].PackFile];
    std::vector<uint8> data;
    std::vector<int16> samples;
    for (size_t i = 0; i < bank.sounds.size(); i++)
    {
        const uint32 start = sizeof(tBankHeader) + (uint32)bank.sounds[i].BankOffset;
        const uint32 stop = sizeof(tBankHeader) + (i + 1 < bank.sounds.size() ? (uint32)bank.sounds[i + 1].BankOffset : s_pLookup[bankId].NumBytes);
        const uint32 from = MAX(start, offset), to = MIN(stop, end);
        if (from >= to)
            continue;

        // a few aren't there, they're silent
        auto it = pack.sounds.find(GetSoundKey(bank.number, (uint32)i + 1));
        if (it == pack.sounds.end() || !ReadSound(pack, it->second, data))
            continue;
        samples.assign((stop - start + 1) / 2, 0);
        DecodeSound(data, bank.sounds[i].Frequency, samples.data(), (uint32)samples.size());
        memcpy(pDest + (from - offset), (const char*)samples.data() + (from - start), to - from);
    }
}

static void ReaderThread()
{
    std::unique_lock<std::mutex> lock(s_readerMutex);
    for (;;)
    {
        s_readerCondition.wait(lock, [] { return s_bReadQueued || s_bReaderQuit; });
        if (s_bReaderQuit)
            break;
        s_bReadQueued = false;
        lock.unlock();
        ReadBankData(s_readBank, s_readOffset, s_pReadDest, s_readSize);
        lock.lock();
        s_bReading = false;
    }
}

// SOUNDINF.DAT: the number of banks, how many sounds each has, then all the sounds
void CAEMobileFiles::BuildBanks(tBankLookup* pLookup, int16 NumBanks)
{
    s_pLookup = pLookup;
    s_banks.clear();

    FILE* fid = CFileMgr::OpenFile("AUDIO\\CONFIG\\SOUNDINF.DAT", "rb");
    uint32 count = 0;
    CFileMgr::Read(fid, (char*)&count, sizeof(count));
    std::vector<uint32> numSounds(MIN(count, (uint32)NumBanks));
    if (count == (uint32)NumBanks && CFileMgr::Read(fid, (char*)numSounds.data(), (int32)(count * sizeof(uint32))) == (int32)(count * sizeof(uint32)))
    {
        std::vector<uint32> numbers(s_packs.size());
        s_banks.resize(count);
        for (uint32 i = 0; i < count && numSounds[i] <= SFX_BANK_MAX_SOUNDS; i++)
        {
            const int32 size = (int32)(numSounds[i] * sizeof(tSound));
            std::vector<tSound> sounds(numSounds[i]);
            if (CFileMgr::Read(fid, (char*)sounds.data(), size) != size)
                break;
            s_banks[i].sounds.swap(sounds);
            s_banks[i].number = pLookup[i].PackFile < numbers.size() ? ++numbers[pLookup[i].PackFile] : 0;
        }
    }
    else
        CFileMgr::LogError("file couldn't be read: AUDIO\\CONFIG\\SOUNDINF.DAT");
    if (fid)
        CFileMgr::CloseFile(fid);

    s_bReaderQuit = false;
    s_reader = std::thread(ReaderThread);
    CLog::Print("* audio: the mobile game's sounds, %u banks", (unsigned)s_banks.size());
}

void CAEMobileFiles::ShutdownBanks()
{
    if (s_reader.joinable())
    {
        {
            std::lock_guard<std::mutex> lock(s_readerMutex);
            s_bReaderQuit = true;
        }
        s_readerCondition.notify_one();
        s_reader.join();
    }
    for (SMobilePack& pack : s_packs)
    {
        if (pack.pFile)
            CFileMgr::CloseFile(pack.pFile);
        pack.pFile = NULL;
    }
}

void CAEMobileFiles::RebuildBanks(tBankLookup* pLookup, int16 NumBanks, std::vector<bool>& changed)
{
    changed.assign(NumBanks, false);
}

void CAEMobileFiles::ReadBank(int16 BankID, uint32 Offset, void* pDest, uint32 NumBytes)
{
    {
        std::lock_guard<std::mutex> lock(s_readerMutex);
        s_readBank = BankID;
        s_readOffset = Offset;
        s_readSize = NumBytes;
        s_pReadDest = (char*)pDest;
        s_bReadQueued = true;
        s_bReading = true;
    }
    s_readerCondition.notify_one();
}

int CAEMobileFiles::GetBankReadStatus()
{
    return s_bReading ? CDSTREAM_STATUS_READING : 0;
}
