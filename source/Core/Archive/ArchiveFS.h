//----------------------------------------------------------
//
//   SA:MP Multiplayer Modification For GTA:SA
//   Copyright 2004-2006 SA:MP team
//
//----------------------------------------------------------

#pragma once

#include "ArchiveCommon.h"

#include <stdio.h>

#define FS_INVALID_FILE (-1)

class CArchiveFS
{
private:
    FILE* m_pFile;
    SAA_FILE_HEADER m_Header;
    // as the file has them, tea decrypted but still obfuscated: the files' keys are taken from these bytes
    SAA_ENTRY m_aEntries[SAA_MAX_ENTRIES];
    // the files read so far
    uint8* m_apFileData[SAA_MAX_ENTRIES];
    // all bits set if the signature checked out, else 0
    uint32 m_dwObfsMask;

    bool VerifySignature(uint32 dwSignOffset);
    SAA_ENTRY GetEntry(uint32 dwIndex) const;

public:
    CArchiveFS();
    ~CArchiveFS();

    CArchiveFS(const CArchiveFS&) = delete;
    CArchiveFS& operator=(const CArchiveFS&) = delete;

    // once per object, false if the file isn't there or isn't an archive
    bool Load(const char* szFileName);

    // the hash of a file's name (without a path), in any case
    static uint32 HashFileName(const char* szFileName);

    // the file's index or FS_INVALID_FILE
    int32 GetFileIndex(uint32 dwFileHash) const;
    uint32 GetFileSize(int32 nFileIndex) const;
    // stays until the archive is deleted
    const uint8* GetFileData(int32 nFileIndex);

    uint32 GetNumFiles() const;
    // whether the rsa signature checked out, an unsigned archive loads too
    bool IsVerified() const;
};
