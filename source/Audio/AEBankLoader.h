// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "IOPAudioRPC.h"

// Android's AEBankLoader.h (its name, unconfirmed): the most sounds a bank holds
#define SFX_BANK_MAX_SOUNDS 400

typedef struct
{
    int BankOffset;
    int LoopStartOffset;
    unsigned short Frequency;
    short Headroom;
} tSound;

typedef struct
{
    unsigned int SRAMAddress;
    unsigned int NumBytes;
    int LoadSemaID;
    int PlaySemaID;
    short Bank;
    short NumSounds;
    tSound Sounds[SFX_BANK_MAX_SOUNDS];
} tBankSlot;

typedef struct
{
    unsigned char PackFile;
    unsigned int FileOffset;
    unsigned int NumBytes;
} tBankLookup;

typedef struct
{
    char BaseFilename[9];
    unsigned int FileCopyLSNs[10];
} tSfxPackFile;

typedef struct
{
    tBankSlot* pBankSlot;
    uint32 Offset;
    uint32 NumBytes;
    char* pData;
    void* pBuffer;
    int32 Status;
    int16 Bank;
    int16 BankSlot;
    int16 Sound;
    uint8 PackFile;
} tBankRequest;

typedef struct
{
    int16 NumSounds;
    tSound Sounds[SFX_BANK_MAX_SOUNDS];
} tBankHeader;

// Android's loader reads its banks another way, so what's past m_bInitialised comes from this binary, with invented
// names.
class CAEBankLoader
{
protected:
    tBankSlot* m_pBankSlotData;
    tBankLookup* m_pBankLookupData;
    tSfxPackFile* m_pSfxPakLookupData;
    int16 m_nBankSlotCount;
    int16 m_nBankCount;
    int16 m_nSfxPakCount;
    bool m_bInitialised;
    uint32 field_18;
    char* field_1c;
    int32* field_20;
    tBankRequest field_24[50];
    int16 field_664;
    int16 field_668;
    int16 field_66a;
    int16 field_66c[60]; // a bank slot's: 60 from the 0x6e4 bytes CAEAudioHardware::Initialise allocates

public:
    CAEBankLoader();
    ~CAEBankLoader();
    bool Initialise();
    void readAudioStreams();
    float GetSoundHeadroom(uint16 SoundID, int16 BankSlotID);
    void UpdateVirtualChannels(tVirtualChannelSettings* pSettings, int16* pSoundLengths, int16* pLoopTimes);

protected:
    tBankLookup* GetBankLookup(uint16 BankID);
    // a bank slot's memory, NumBytes of it: its part of field_1c, or with the mods' banks a larger block of its own
    char* GetBankSlotMemory(int16 BankSlotID, uint32 NumBytes);
    bool LoadBankSlotFile();
    bool LoadBankLookupFile();
    bool LoadSFXPakLookupFile();
    // real name unknown: named from what it does: empties the 50 bank requests (was sub_4dfb60)
    void InitialiseBankRequests();
    // real name unknown: named from what it does: lays the bank slots out in SRAMAddress order (was sub_4dfba0)
    void CalculateBankSlotAddresses();
};
