#pragma once

#include "../Core/_types.h"
#include "ColModel.h"

#include <vector>

// a record's tag, read as a little-endian word: its version
#define COL_FILE_TAG_COLL 0x4C4C4F43 // "COLL"
#define COL_FILE_TAG_COL2 0x324C4F43 // "COL2"
#define COL_FILE_TAG_COL3 0x334C4F43 // "COL3"
#define COL_FILE_TAG_COL4 0x344C4F43 // "COL4"

#define COL_NAME_LENGTH 22
// the header's bytes that its size counts besides the model's: the name and the id
#define COL_HEADER_SIZE_COUNTED 24

struct tColHeader
{
    uint32 tag;
    int32 size;
    char name[COL_NAME_LENGTH];
    uint16 modelId;
};
VALIDATE_SIZE(tColHeader, 32);

// a record of a col file, read
struct SColRecord
{
    uint16 modelId;
    char name[COL_NAME_LENGTH + 1];
    // false for one too short for its version
    bool bRead;
    CColModel model;
};

// reads the col files' records into the models' collision
class CColLoader
{
public:
    static bool IsColTag(uint32 tag);
    // pData: the record past its header
    static bool LoadModel(uint32 tag, uint8* pData, uint32 size, CColModel& colModel);
    static void LoadFile(const char* pFilename, int32 slot);
    // any thread may read them, the game gives them to the slot's models
    static std::vector<SColRecord> ReadFile(uint8* pBuffer, uint32 size);
    static void AddToModels(std::vector<SColRecord>& aRecords, int32 slot);
    // finds the slot's models too
    static void AddToModelsFirstTime(std::vector<SColRecord>& aRecords, int32 slot);
};
