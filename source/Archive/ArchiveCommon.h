//----------------------------------------------------------
//
//   SA:MP Multiplayer Modification For GTA:SA
//   Copyright 2004-2006 SA:MP team
//
//----------------------------------------------------------

#pragma once

#include "../platform/wintypes.h"
#include "Stream.h"

// deviation: the client's reader only, the archive tool's writer side (ARCTOOL) isn't ported

// SAA_FILE_ID := {'S', 'A', 'M', 'P'} ignoring first 3 bits of each char
//	first 3 bits are 010 anyhow :)
#define SAA_FILE_ID 0x83433
#define SAA_FILE_VERSION 2
#define SAA_BLOCK_SIZE 2048

#define SAA_MAX_ENTRIES 256

#define SAA_MAX_FAKEDATA 120

// the bitfields are laid out lowest bit first, as msvc's and the itanium abi's both do on little endian
typedef struct _SAA_ENTRY
{
    DWORD dwFileNameHash;
    union
    {
        struct
        {
            DWORD dwPrevEntry : 8; // index to previous entry (link to fake entry if none)
            DWORD dwFileSize : 24; // 24bits = max filesize of 16mb
        };
        DWORD dwDataBlock;
    };
} SAA_ENTRY;
static_assert(sizeof(SAA_ENTRY) == 8, "SAA_ENTRY is the file's 8 bytes");

typedef struct _SAA_FILE_HEADER
{
    // This is a fake header
    struct VER1_HEADER
    {
        DWORD dwSAAV;
        DWORD dwFileCount;
        WORD wFakeData[SAA_MAX_FAKEDATA];
    } headerV1; /* 248 bytes */

    struct VER2_HEADER
    {
        union
        {
            struct
            {
                DWORD dwSAMPID : 20;
                DWORD dwVersion : 3;
                DWORD dwSignSize : 8;
                DWORD dwPadding1 : 1;
            };
            DWORD dwCompleteID;
        };
        union
        {
            struct
            {
                DWORD dwPadding2 : 5;
                DWORD dwInvalidIndex : 8;
                DWORD dwPadding3 : 19;
            };
            DWORD dwXORKey;
        };
    } headerV2; /* 8 bytes */

    DWORD dwFakeDataSize;

    _SAA_FILE_HEADER()
    {
        dwFakeDataSize = SAA_MAX_FAKEDATA;
    }

    DWORD SizeOf()
    {
        return (sizeof(DWORD) * 2 + sizeof(WORD) * dwFakeDataSize + sizeof(VER2_HEADER));
    }

    bool VerifyIdentifier()
    {
        return ((headerV2.dwSAMPID == SAA_FILE_ID) && (headerV2.dwVersion == SAA_FILE_VERSION));
    }

    void XorV2Identifier()
    {
        this->headerV2.dwCompleteID ^= this->headerV2.dwXORKey;
    }

    // deviation: false when the file is shorter than the header, the original read on regardless
    bool Read(CAbstractStream* pStream)
    {
        DWORD dwV1Size = sizeof(DWORD) * 2 + sizeof(WORD) * dwFakeDataSize;
        if (pStream->Read(&headerV1, dwV1Size) != dwV1Size)
            return false;
        return pStream->Read(&headerV2, sizeof(VER2_HEADER)) == sizeof(VER2_HEADER);
    }

} SAA_FILE_HEADER;
static_assert(sizeof(SAA_FILE_HEADER::VER2_HEADER) == 8, "VER2_HEADER is the file's 8 bytes");
