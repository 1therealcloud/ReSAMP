//----------------------------------------------------------
//
//   SA:MP Multiplayer Modification For GTA:SA
//   Copyright 2004-2006 SA:MP team
//
//----------------------------------------------------------

#pragma once

#include "Hasher.h"
#include "KeyPair.h"

class CSigner
{
private:
    BYTE* m_pbSignature;
    DWORD m_dwLength;

public:
    CSigner(void);
    ~CSigner(void);

    void SetSignature(DWORD dwLength, BYTE* pbSignature);
    BOOL VerifySignature(CHasher* pHasher, CKeyPair* pKeyPair);
};
