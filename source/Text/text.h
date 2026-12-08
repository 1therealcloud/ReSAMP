// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"

#include <stddef.h>

// the CD error text CText keeps from the GXT's CDERROR (LoadedCDErrorText)
#define CD_ERROR_TEXT_LENGTH 255 // real name unknown

// the GXT's header (two UInt16s, which Load skips) before its first chunk
#define GXT_HEADER_SIZE 4 // real name unknown
#define GXT_TABL_ENTRY_SIZE 12 // a table's 8 byte name and 32-bit offset

// the text strings the game builds GXT text in (gGxtString, gGxtString2), CText::Get's empty answer
// (GxtErrorString), and GxtCharToAscii's and GxtCharToAsciiForSaveLoad's results
#define GXT_STRING_LENGTH 550       // real name unknown
#define GXT_ERROR_STRING_LENGTH 25  // real name unknown
#define GXT_ASCII_STRING_LENGTH 256 // real name unknown

// PC's text is a byte a character: the labels of the functions here take char * (Pc) where Android's take GxtChar *
class CKeyEntry
{
public:
    char* pData;
    uint32 TextHashKey;
};

class CKeyArray
{
public:
    CKeyEntry* pBuffer;
    uint32 Count;

    CKeyArray()
    {
        pBuffer = NULL;
        Count = 0;
    }
    ~CKeyArray()
    {
        Unload();
    }
    bool Load(const uint32 Bytes, s_native FileId, uint32* pNumCharsRead, bool LoadFromMemoryCard);
    void Unload();
    void Update(char* pDataBuffer);
    char* Search(const char* pSearchKey, bool* bFoundTheText);
    CKeyEntry* BinarySearch(const uint32 hash_key, CKeyEntry* pBuffer, int16 StartIndex, int16 EndIndex);
};

class CData
{
public:
    char* pBuffer;
    int32 Count;

    CData()
    {
        pBuffer = NULL;
        Count = 0;
    }
    ~CData()
    {
        Unload();
    }
    bool Load(const uint32 Bytes, s_native FileId, uint32* pNumCharsRead, bool LoadFromMemoryCard);
    void Unload();
};

struct ChunkHeader
{
    char Type[4];
    uint32 Size;
};

class CText
{
    CKeyArray KeyArray;
    CData Data;
    uint8 LanguageCode;
    bool bTextIsLoaded;
    char LoadedCDErrorText[CD_ERROR_TEXT_LENGTH];

public:
    CText();
    ~CText();
    bool ReadChunkHeader(ChunkHeader* pHead, s_native FileId, uint32* pNumCharsRead, bool LoadFromMemoryCard);
    void Load();
    void Unload();
    char* Get(const char* Ident);
    bool IsJapanese();
    bool IsBasicTextLoaded()
    {
        return bTextIsLoaded;
    }
    char* GetLoadedCDErrorText()
    {
        return LoadedCDErrorText;
    }
};

// defined in text.cpp
extern CText TheText;
extern "C" char GxtErrorString[GXT_ERROR_STRING_LENGTH];
char* GxtCharToAscii(char* pInString, uint8 amount_to_shift);
extern "C" char gGxtString[GXT_STRING_LENGTH];
extern "C" char gGxtString2[GXT_STRING_LENGTH];
char* GxtCharToAsciiForSaveLoad(char* pInString);
void TextCopy(char* pOutStr, const char* pInStr);
