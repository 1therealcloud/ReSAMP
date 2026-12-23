#pragma once

#include "../Core/dma.h"

class CColModel;

// reads the col files' records into the models' collision
class CColLoader
{
public:
    static bool LoadCollisionFile(uint8* pBuffer, uint32 size, uint8 level);
    static void LoadCollisionFile(const char* pFilename, uint8 level);
    static bool LoadCollisionFileFirstTime(uint8* pBuffer, uint32 size, uint8 level);
    static void LoadCollisionModel(uint8* p, CColModel& colModel, const char* pColModelName);
    static void LoadCollisionModelVer2(uint8* pData, uint32 size, CColModel& colModel, const char* pColModelName);
    static void LoadCollisionModelVer3(uint8* pData, uint32 size, CColModel& colModel, const char* pColModelName);
    static void LoadCollisionModelVer4(uint8* pData, uint32 size, CColModel& colModel, const char* pColModelName);
};
