#pragma once

#include "../Core/dma.h"
#include "AEBankLoader.h"
#include "IOPAudioRPC.h"

// This build keeps its banks in one block of memory and has no virtual functions, so this is Android's name for what
// shares CAEBankLoader's members.
class CAEMP3BankLoader : public CAEBankLoader
{
public:
    CAEMP3BankLoader() {} // 4dfb10: m_bInitialised and field_66a, as Android's CAEBankLoader's sets the first
    // declared as Android's is (virtual there, and this build has no vtable), and like the constructor not defined here:
    // the original has one destructor, 4dfb20, in AEPCBankLoader.cpp's run, which CAEAudioHardware::Terminate calls.
    // Implicit, it was an inline copy of AEAudioHardwarePC.cpp's (#3751)
    ~CAEMP3BankLoader() {}
    bool IsSoundBankLoaded(uint16 BankID, int16 BankSlotID);
    bool GetSoundBankLoadingStatus(uint16 BankID, int16 BankSlotID);
    void* GetSoundBuffer(uint16 SoundID, int16 BankSlotID, uint32* pNumBytes, uint16* pFrequency);
    int GetLoopOffset(uint16 SoundID, int16 BankSlotID);
    bool IsSoundLoaded(uint16 BankID, uint16 SoundID, int16 BankSlotID);
    uint8 GetSoundLoadingStatus(uint16 BankID, uint16 SoundID, int16 BankSlotID);
    void LoadSoundBank(uint16 BankID, int16 BankSlotID);
    void LoadSound(uint16 BankID, uint16 SoundID, int16 BankSlotID);
    // mod loader: CModAudio's waves changed. The reads on their way end, the banks are built again, and the slots
    // holding a changed bank have their sounds stopped and load it again (std.bank's ReloadBankSlot)
    void ReloadModBanks();
};
