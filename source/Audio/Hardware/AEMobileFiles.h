// the mobile game's sounds: its .osw packs are zips of mp3s with nothing deflated. The banks are put together from them
// as the pc's packs have them: the sounds' places, sizes and rates are kept in AUDIO\CONFIG\SOUNDINF.DAT
#pragma once

#include "AEModFiles.h"

class CAEMobileFiles : public CAEModFiles
{
public:
    static void Initialise();            // takes g_pAEModFiles over if the mobile packs are there and the pc's aren't

    bool HasBankFiles() override
    {
        return true;
    }
    bool HasMp3Tracks() override
    {
        return true;
    }
    void SetSfxPaks(const tSfxPackFile* pPaks, int16 NumPaks) override;
    void BuildBanks(tBankLookup* pLookup, int16 NumBanks) override;
    void ShutdownBanks() override;
    void RebuildBanks(tBankLookup* pLookup, int16 NumBanks, std::vector<bool>& changed) override;
    void ReadBank(int16 BankID, uint32 Offset, void* pDest, uint32 NumBytes) override;
    int GetBankReadStatus() override;
};
