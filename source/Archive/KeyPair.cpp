//----------------------------------------------------------
//
//   SA:MP Multiplayer Modification For GTA:SA
//   Copyright 2004-2006 SA:MP team
//
//----------------------------------------------------------

#include "KeyPair.h"

#include <stdio.h>
#include <string.h>

// a PUBLICKEYBLOB: BLOBHEADER (type, version, reserved, algorithm), RSAPUBKEY (magic, bit length, public exponent),
// then the modulus little endian
#define KEYPAIR_PUBLICKEYBLOB 0x06
#define KEYPAIR_RSA1_MAGIC 0x31415352
#define KEYPAIR_BLOB_HEADER_SIZE 20

//------------------------------------

// legacy
DWORD CKeyPair::ms_dwRSAKeySize = 1024;

//------------------------------------

static DWORD KeyPairReadDword(const BYTE* pbData)
{
    return pbData[0] | ((DWORD)pbData[1] << 8) | ((DWORD)pbData[2] << 16) | ((DWORD)pbData[3] << 24);
}

//------------------------------------

CKeyPair::CKeyPair(CCryptoContext* pContext)
{
    m_pContext = pContext;
    m_bLoaded = false;
    m_dwPubExp = 0;
    m_dwModulusSize = 0;
}

//------------------------------------

CKeyPair::~CKeyPair(void)
{
    if (m_bLoaded)
        ReleaseKey();
}
//------------------------------------

void CKeyPair::ReleaseKey()
{
    // Destroy the key pair
    m_bLoaded = false;
    m_dwPubExp = 0;
    m_dwModulusSize = 0;
}

//------------------------------------

void CKeyPair::LoadFromMemory(DWORD dwPubKeySize, BYTE* pbPubKeyBlob, BYTE bytXORKey)
{
    BYTE* pbKeyBlob;

    // Un-XOR keys from memory
    if (bytXORKey != 0)
    {
        pbKeyBlob = new BYTE[dwPubKeySize];
        for (DWORD i = 0; i < dwPubKeySize; i++)
            pbKeyBlob[i] = pbPubKeyBlob[i] ^ bytXORKey;
    }
    else
    {
        pbKeyBlob = pbPubKeyBlob;
    }

    // Import the key
    // deviation: the blob is read here in place of CryptImportKey, a blob that isn't an rsa public key loads nothing
    // (the original's import failed silently too, and its verify then failed)
    if (m_bLoaded)
        ReleaseKey();
    if (dwPubKeySize >= KEYPAIR_BLOB_HEADER_SIZE && pbKeyBlob[0] == KEYPAIR_PUBLICKEYBLOB && KeyPairReadDword(pbKeyBlob + 8) == KEYPAIR_RSA1_MAGIC)
    {
        DWORD dwModulusSize = KeyPairReadDword(pbKeyBlob + 12) / 8;
        if (dwModulusSize != 0 && dwModulusSize <= KEYPAIR_MAX_MODULUS_SIZE && dwPubKeySize >= KEYPAIR_BLOB_HEADER_SIZE + dwModulusSize)
        {
            m_dwPubExp = KeyPairReadDword(pbKeyBlob + 16);
            m_dwModulusSize = dwModulusSize;
            memcpy(m_pbModulus, pbKeyBlob + KEYPAIR_BLOB_HEADER_SIZE, dwModulusSize);
            m_bLoaded = true;
        }
    }

    // Clean up
    if (bytXORKey != 0)
    {
        delete[] pbKeyBlob;
    }
}

//------------------------------------
