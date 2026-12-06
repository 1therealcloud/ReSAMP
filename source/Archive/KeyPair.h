//----------------------------------------------------------
//
//   SA:MP Multiplayer Modification For GTA:SA
//   Copyright 2004-2006 SA:MP team
//
//----------------------------------------------------------

#pragma once

#include "CryptoContext.h"

// the largest modulus a key can hold, in bytes
#define KEYPAIR_MAX_MODULUS_SIZE 512

class CKeyPair
{
private:
    // legacy
    static DWORD ms_dwRSAKeySize;

    // deviation: the public key's parts in place of the wincrypt key (HCRYPTKEY): the modulus little endian, as a
    // PUBLICKEYBLOB has it
    bool m_bLoaded;
    DWORD m_dwPubExp;
    DWORD m_dwModulusSize;
    BYTE m_pbModulus[KEYPAIR_MAX_MODULUS_SIZE];
    CCryptoContext* m_pContext;

public:
    CKeyPair(CCryptoContext* pContext);

    ~CKeyPair(void);

    void LoadFromMemory(DWORD dwPubKeySize, BYTE* pbPubKeyBlob, BYTE bytXORKey);

    void ReleaseKey();

    // deviation: the key's parts, the original handed the wincrypt key to CryptVerifySignature (GetContainer)
    bool IsLoaded() const
    {
        return m_bLoaded;
    }
    DWORD GetPublicExponent() const
    {
        return m_dwPubExp;
    }
    DWORD GetModulusSize() const
    {
        return m_dwModulusSize;
    }
    const BYTE* GetModulus() const
    {
        return m_pbModulus;
    }
};
