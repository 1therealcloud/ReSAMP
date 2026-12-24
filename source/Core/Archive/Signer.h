//----------------------------------------------------------
//
//   SA:MP Multiplayer Modification For GTA:SA
//   Copyright 2004-2006 SA:MP team
//
//----------------------------------------------------------

#pragma once

#include "KeyPair.h"

// a sha-1 digest
#define SIGNER_HASH_SIZE 20

// whether pbSignature is the key's signature of the digest pbHash (SIGNER_HASH_SIZE bytes)
bool SignerVerify(const uint8* pbSignature, uint32 dwLength, const uint8* pbHash, const CKeyPair& keyPair);
