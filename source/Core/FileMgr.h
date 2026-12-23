#pragma once

#include "dma.h"

// windows.h defines this as a macro, and a file can include it before this header
#ifdef GetCurrentDirectory
#undef GetCurrentDirectory
#endif

// the longest line LoadLine gives
#define FILE_LINE_LEN 512

// a line LoadLine gave that's to be skipped: empty or a comment
#define LINE_IS_EMPTY_OR_COMMENT(pLine) (*(pLine) == '\0' || *(pLine) == '#')

class CFileMgr
{
public:
    static void Initialise();
    static void ChangeDir(const char* pDirName);
    static void SetDir(const char* pDirName);
    static void SetDirMyDocuments();
    // file ids are pointer-wide: a FILE *
    static int32 LoadFile(const char* pFilename, uint8* pBuffer, int32 bufferSize, const char* pReadString);
    // a file that doesn't open is logged, unless the game does without it (bOptional)
    static s_native OpenFile(const char* pFilename, const char* pReadString, bool bOptional = false);
    static int32 Read(s_native id, char* pData, int32 size);
    static int32 Write(s_native id, char* pData, int32 size);
    static bool Seek(s_native id, int32 offset, int32 origin);
    static bool ReadLine(s_native id, char* pLine, int32 maxLen);
    // a data file's next line, control characters and commas as spaces, without the leading ones. valid until the next
    // call, NULL at the end
    static char* LoadLine(s_native id);
    // the same from a file in memory, moves pData and size past the line
    static char* LoadLine(uint8** ppData, int32& size);
    static int32 CloseFile(s_native id);
    static int32 GetTotalSize(s_native id);
    // a "! " line in the console, each text once as some files are tried again and again
    static void LogError(const char* pFormat, ...);
    // that a file didn't open, and whether it's there
    static void LogOpenError(const char* pFilename);

    static char* GetCurrentDirectory()
    {
        return ms_dirName;
    }
    // mod loader: the game's folder, what SetDir's names are under (with a trailing separator)
    static const char* GetRootDirectory()
    {
        return ms_rootDirName;
    }

    // the user's files (settings, gallery, user tracks), its folders are made at the first call
    static const char* GetUserDirectory();

private:
    static char ms_rootDirName[128];
    static char ms_dirName[128];
};
