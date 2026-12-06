//----------------------------------------------------------
//
//   SA:MP Multiplayer Modification For GTA:SA
//   Copyright 2004-2006 SA:MP team
//
//----------------------------------------------------------

#include "Signer.h"

#include <string.h>

// deviation: CryptVerifySignatureA(CRYPT_NOHASHOID) done here: the signature, little endian as wincrypt keeps it, is
// raised to the public exponent modulo the key's modulus, and the block has to be pkcs #1 v1.5's type 1 padding
// around the bare sha-1 digest (no DigestInfo, that's what CRYPT_NOHASHOID leaves out): 00 01 ff .. ff 00 digest

// a number of KEYPAIR_MAX_MODULUS_SIZE bytes in 32 bit words, lowest first, and a word for the carry
#define SIGNER_MAX_WORDS (KEYPAIR_MAX_MODULUS_SIZE / 4 + 1)

// pkcs #1 v1.5 wants at least 8 bytes of padding
#define SIGNER_MIN_PADDING 8

//------------------------------------

static void SignerFromBytes(DWORD* pdwOut, int nWords, const BYTE* pbBytes, DWORD dwLength)
{
    memset(pdwOut, 0, nWords * sizeof(DWORD));
    for (DWORD i = 0; i < dwLength; i++)
        pdwOut[i / 4] |= (DWORD)pbBytes[i] << ((i % 4) * 8);
}

//------------------------------------

static int SignerCompare(const DWORD* pdwA, const DWORD* pdwB, int nWords)
{
    for (int i = nWords - 1; i >= 0; i--)
    {
        if (pdwA[i] != pdwB[i])
            return pdwA[i] < pdwB[i] ? -1 : 1;
    }
    return 0;
}

//------------------------------------

static void SignerSubtract(DWORD* pdwA, const DWORD* pdwB, int nWords)
{
    DWORD dwBorrow = 0;
    for (int i = 0; i < nWords; i++)
    {
        unsigned long long qwDiff = (unsigned long long)pdwA[i] - pdwB[i] - dwBorrow;
        pdwA[i] = (DWORD)qwDiff;
        dwBorrow = (DWORD)(qwDiff >> 63);
    }
}

//------------------------------------

static void SignerAdd(DWORD* pdwA, const DWORD* pdwB, int nWords)
{
    DWORD dwCarry = 0;
    for (int i = 0; i < nWords; i++)
    {
        unsigned long long qwSum = (unsigned long long)pdwA[i] + pdwB[i] + dwCarry;
        pdwA[i] = (DWORD)qwSum;
        dwCarry = (DWORD)(qwSum >> 32);
    }
}

//------------------------------------

// pdwOut = pdwA * pdwB mod pdwMod, all below pdwMod: shift and add from a's top bit, reduced each step
static void SignerMulMod(DWORD* pdwOut, const DWORD* pdwA, const DWORD* pdwB, const DWORD* pdwMod, int nWords)
{
    DWORD pdwResult[SIGNER_MAX_WORDS];
    memset(pdwResult, 0, sizeof(pdwResult));

    for (int nBit = (nWords - 1) * 32 - 1; nBit >= 0; nBit--)
    {
        // the result stays below the modulus, so doubling it fits in the carry word
        for (int i = nWords - 1; i > 0; i--)
            pdwResult[i] = (pdwResult[i] << 1) | (pdwResult[i - 1] >> 31);
        pdwResult[0] <<= 1;
        if (SignerCompare(pdwResult, pdwMod, nWords) >= 0)
            SignerSubtract(pdwResult, pdwMod, nWords);

        if ((pdwA[nBit / 32] >> (nBit % 32)) & 1)
        {
            SignerAdd(pdwResult, pdwB, nWords);
            if (SignerCompare(pdwResult, pdwMod, nWords) >= 0)
                SignerSubtract(pdwResult, pdwMod, nWords);
        }
    }

    memcpy(pdwOut, pdwResult, nWords * sizeof(DWORD));
}

//------------------------------------

CSigner::CSigner(void)
{
    m_dwLength = 0;
    m_pbSignature = NULL;
}

//------------------------------------

CSigner::~CSigner(void)
{
    if (m_pbSignature != NULL)
        delete[] m_pbSignature;
}

//------------------------------------

void CSigner::SetSignature(DWORD dwLength, BYTE* pbSignature)
{
    if (m_pbSignature != NULL)
        delete[] m_pbSignature;

    m_dwLength = dwLength;
    m_pbSignature = new BYTE[dwLength];
    memcpy(m_pbSignature, pbSignature, m_dwLength);
}

//------------------------------------

BOOL CSigner::VerifySignature(CHasher* pHasher, CKeyPair* pKeyPair)
{
    if (m_pbSignature == NULL || !pKeyPair->IsLoaded())
        return FALSE;

    // wincrypt takes a signature of the modulus' length only
    DWORD dwModulusSize = pKeyPair->GetModulusSize();
    if (m_dwLength != dwModulusSize || dwModulusSize < 3 + SIGNER_MIN_PADDING + HASHER_HASH_SIZE)
        return FALSE;

    int nWords = (int)((dwModulusSize + 3) / 4) + 1;

    DWORD pdwModulus[SIGNER_MAX_WORDS];
    DWORD pdwSignature[SIGNER_MAX_WORDS];
    SignerFromBytes(pdwModulus, nWords, pKeyPair->GetModulus(), dwModulusSize);
    SignerFromBytes(pdwSignature, nWords, m_pbSignature, m_dwLength);

    if (SignerCompare(pdwSignature, pdwModulus, nWords) >= 0)
        return FALSE;

    // left to right square and multiply over the exponent's bits
    DWORD pdwResult[SIGNER_MAX_WORDS];
    memset(pdwResult, 0, sizeof(pdwResult));
    pdwResult[0] = 1;

    DWORD dwExp = pKeyPair->GetPublicExponent();
    for (int nBit = 31; nBit >= 0; nBit--)
    {
        SignerMulMod(pdwResult, pdwResult, pdwResult, pdwModulus, nWords);
        if ((dwExp >> nBit) & 1)
            SignerMulMod(pdwResult, pdwResult, pdwSignature, pdwModulus, nWords);
    }

    // the block big endian, as pkcs #1 lays it out
    BYTE pbBlock[KEYPAIR_MAX_MODULUS_SIZE];
    for (DWORD i = 0; i < dwModulusSize; i++)
    {
        DWORD dwByte = dwModulusSize - 1 - i;
        pbBlock[i] = (BYTE)(pdwResult[dwByte / 4] >> ((dwByte % 4) * 8));
    }

    BYTE pbHash[HASHER_HASH_SIZE];
    pHasher->GetHash(pbHash);

    DWORD dwPadEnd = dwModulusSize - HASHER_HASH_SIZE - 1;
    if (pbBlock[0] != 0x00 || pbBlock[1] != 0x01 || pbBlock[dwPadEnd] != 0x00)
        return FALSE;
    for (DWORD i = 2; i < dwPadEnd; i++)
    {
        if (pbBlock[i] != 0xff)
            return FALSE;
    }

    return memcmp(pbBlock + dwPadEnd + 1, pbHash, HASHER_HASH_SIZE) == 0;
}

//------------------------------------
