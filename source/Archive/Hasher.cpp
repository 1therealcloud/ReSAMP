//----------------------------------------------------------
//
//   SA:MP Multiplayer Modification For GTA:SA
//   Copyright 2004-2006 SA:MP team
//
//----------------------------------------------------------

#include "Hasher.h"

//------------------------------------

CHasher::CHasher(CCryptoContext* pContext)
{
    (void)pContext;

    // Generate a hash container
    m_Hash.Reset();
    m_bFinal = false;
}

//------------------------------------

CHasher::~CHasher(void) {}

//------------------------------------

void CHasher::AddData(DWORD dwDataLength, BYTE* pbData)
{
    // Add the data to be hashed
    m_Hash.Update(pbData, dwDataLength);
}

//------------------------------------

void CHasher::GetHash(BYTE* pbHash)
{
    // wincrypt's hash takes no more data once its value is read, nor does this one
    if (!m_bFinal)
    {
        m_Hash.Final();
        m_bFinal = true;
    }
    m_Hash.GetHash(pbHash);
}

//------------------------------------
