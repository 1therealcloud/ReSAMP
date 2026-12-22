#include "FileMgr.h"

#include "../Archive/ArchiveFiles.h"
#include "../platform/platform.h"

#include <stdio.h>
#include <string.h>

// InitUserDirectories
#include "../app/app.h"

uint32 CFileMgr::ms_layerStart;
int32 CFileMgr::ms_dualLayer;
char CFileMgr::ms_rootDirName[128];
char CFileMgr::ms_dirName[128];

void CFileMgr::Initialise()
{
    GetWorkingDirectory(ms_rootDirName, 128);
    StrCat(ms_rootDirName, "\\");
}

void CFileMgr::ChangeDir(const char* pDirName)
{
    if (*pDirName == '\\')
    {
        StrCopy(ms_dirName, ms_rootDirName);
        pDirName++;
    }

    if (*pDirName != '\0')
    {
        StrCat(ms_dirName, pDirName);
        if (pDirName[strlen(pDirName) - 1] != '\\')
            StrCat(ms_dirName, "\\");
    }

    SetWorkingDirectory(ms_dirName);
}

void CFileMgr::SetDir(const char* pDirName)
{
    StrCopy(ms_dirName, ms_rootDirName);
    if (*pDirName != '\0')
    {
        StrCat(ms_dirName, pDirName);
        if (pDirName[strlen(pDirName) - 1] != '\\')
            StrCat(ms_dirName, "\\");
    }

    SetWorkingDirectory(ms_dirName);
}

void CFileMgr::SetDirMyDocuments()
{
    StrCopy(ms_dirName, InitUserDirectories());
    SetWorkingDirectory(ms_dirName);
}

int32 CFileMgr::LoadFile(const char* pFilename, uint8* pBuffer, int32 bufferSize, const char* pReadString)
{
    // sa-mp: samp.saa's file first, as its hooked CreateFileA served the game's fopen
    FILE* fp = ArchiveFOpen(pFilename, pReadString);
    if (fp == NULL)
        return -1;

    int32 total = 0;
    int32 numRead;
    do
    {
        numRead = (int32)fread(&pBuffer[total], 1, 0x4000, fp);
        if (numRead < 0)
            return -1;
        total += numRead;
    }
    while (numRead == 0x4000);

    pBuffer[total] = 0;
    fclose(fp);
    return total;
}

s_native CFileMgr::OpenFile(const char* pFilename, const char* pReadString)
{
    // off windows the game's backslashed, any-case names are looked up (GameFOpen)
    // sa-mp: samp.saa's file first, as its hooked CreateFileA served the game's fopen
    return (s_native)ArchiveFOpen(pFilename, pReadString);
}

s_native CFileMgr::OpenFileForWriting(const char* pFilename)
{
    return OpenFile(pFilename, "wb");
}

int32 CFileMgr::Read(s_native id, char* pData, int32 size)
{
    // a file that didn't open is an empty one, the crt's calls crash on it
    if (!id)
        return 0;
    return (int32)fread(pData, 1, size, (FILE*)id);
}

int32 CFileMgr::Write(s_native id, char* pData, int32 size)
{
    if (!id)
        return 0;
    return (int32)fwrite(pData, 1, size, (FILE*)id);
}

bool CFileMgr::Seek(s_native id, int32 offset, int32 origin)
{
    if (!id)
        return true;
    return fseek((FILE*)id, offset, origin);
}

bool CFileMgr::ReadLine(s_native id, char* pLine, int32 maxLen)
{
    if (!id || !fgets(pLine, maxLen, (FILE*)id))
        return false;
    // crlf ends as lf, as windows' text mode reads it; elsewhere the data's crlf lines kept a cr that
    // made blank lines count as lines
    size_t length = strlen(pLine);
    if (length >= 2 && pLine[length - 2] == '\r' && pLine[length - 1] == '\n')
    {
        pLine[length - 2] = '\n';
        pLine[length - 1] = '\0';
    }
    else if (length >= 1 && pLine[length - 1] == '\r')
        pLine[length - 1] = '\0';
    return true;
}

int32 CFileMgr::CloseFile(s_native id)
{
    if (!id)
        return EOF;
    return fclose((FILE*)id);
}

int32 CFileMgr::GetTotalSize(s_native id)
{
    if (!id)
        return 0;
    int32 pos = rw::engine->filefuncs.rwftell((void*)id);
    rw::engine->filefuncs.rwfseek((void*)id, 0, SEEK_END);
    int32 size = rw::engine->filefuncs.rwftell((void*)id);
    rw::engine->filefuncs.rwfseek((void*)id, pos, SEEK_SET);
    return size;
}
