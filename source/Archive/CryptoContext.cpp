//----------------------------------------------------------
//
//   SA:MP Multiplayer Modification For GTA:SA
//   Copyright 2004-2006 SA:MP team
//
//----------------------------------------------------------

#include "CryptoContext.h"

//------------------------------------

DWORD CCryptoContext::ms_dwRefCount = 0;

//------------------------------------

CCryptoContext::CCryptoContext(void)
{
    // deviation: no provider to open (CryptAcquireContextA), nothing can fail
    ms_dwRefCount++;
}

//------------------------------------

CCryptoContext::~CCryptoContext(void)
{
    // deviation: no provider to release or key set to delete
    ms_dwRefCount--;
}

//------------------------------------
