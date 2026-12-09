// mod loader: the mods' audio, what Mod Loader's std.bank and std.tracks give the original game. Sound effects: sfx
// packs, loose mono pcm16 waves as <pack>/Bank_<n>/sound_<n>.wav (the pack defaults to GENRL) and the CONFIG files
// (BankLkup.dat, BankSlot.dat, PakFiles.dat, EventVol.dat); streams: the AUDIO\STREAMS packs, StrmPaks.dat and
// TrakLkUp.dat. Without the modloader folder nothing here is set, and the loaders read the game's files as before
#pragma once

#include "../Audio/AEBankLoader.h"

#include <vector>

class CModAudio
{
    // the modloader folder is there, so the bank loader reads through here (the waves a refresh adds too)
    static inline bool ms_bBankFiles = false;

public:
    // finds the mods' audio files; CModLoader::Init calls it, before the audio starts
    static void Init();
    // CModLoader's refresh: the mods' audio files again. The waves' banks are built and loaded again, the rest takes
    // a restart (the stream packs the next track)
    static void Rescan();

    // a config file's path (AUDIO\CONFIG\*.DAT): a mod's copy when one has it, else pGamePath
    static const char* GetConfigPath(const char* pGamePath);
    // a mod's stream pack of that name (AUDIO\STREAMS\*), NULL when none has it; any thread
    static const char* GetStreamPackPath(const char* pBaseFilename);

    static bool HasBankFiles()
    {
        return ms_bBankFiles;
    }
    // the packs in PakFiles.dat's order, each resolved to a mod's copy or the game's
    static void SetSfxPaks(const tSfxPackFile* pPaks, int16 NumPaks);
    // builds the banks with the mods' waves in, setting their lookups' sizes, and starts the bank reader
    static void BuildBanks(tBankLookup* pLookup, int16 NumBanks, int16 NumBankSlots);
    static void ShutdownBanks();
    // the bank loader's, with no read on its way: the banks whose waves changed since they were built are built
    // again from BankLkup.dat's lookups, changed[bank] set for them
    static void RebuildBanks(tBankLookup* pLookup, int16 NumBanks, std::vector<bool>& changed);
    // reads NumBytes of a bank as the game lays it out (header, then the sounds) from Offset, in the background: one
    // read at a time, done when GetBankReadStatus is 0 again
    static void ReadBank(int16 BankID, uint32 Offset, void* pDest, uint32 NumBytes);
    // CdStreamGetStatus's codes: 0 or CDSTREAM_STATUS_READING
    static int GetBankReadStatus();
    // a bank slot's memory for NumBytes: the slot's own (pSlot, SlotBytes) until a bank outgrows it, then a larger
    // block of its own. The old one is kept until shutdown, as a looping sound can still read it
    static char* GetBankSlotMemory(int16 BankSlotID, uint32 NumBytes, char* pSlot, uint32 SlotBytes);
};
