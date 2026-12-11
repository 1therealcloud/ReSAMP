#pragma once

#include "dma.h"

// a line LoadLine gave that's to be skipped: empty or a comment
#define LINE_IS_EMPTY_OR_COMMENT(pLine) (*(pLine) == '\0' || *(pLine) == '#')

class CEntity;

class CFileObjectInstance
{
public:
    float posx;
    float posy;
    float posz;
    float quatx;
    float quaty;
    float quatz;
    float quatw;
    int32 instanceIndex;
    // aaf.flags
    enum
    {
        FLAG_NONE,
        FLAG_LOWPRIORITY,
        FLAG_FULLMATRIX,
        FLAG_UNDERWATER = 4,
        FLAG_TUNNEL = 8,
        FLAG_TUNNELTRANSITION = 16,
    };
    union
    {
        int32 areaCodeAndFlags;
        struct
        {
            int32 areacode : 8;
            int32 flags : 24;
        } aaf;
    };
    int32 lodIndex;
};

class CBoundingBox;
class CColModel;

struct CIPLFileBinaryHeader
{
    int16 iNumObjectInstance;
    int16 iNumMultiBuilding;
    int16 iNumZone;
    int16 iNumCullZone;
    int16 iNumOcclusionVolume;
    int16 iNumEntryExit;
    int16 iNumGarage;
    int16 iNumPickup;
    int16 iNumCarGenerator;
    int16 iNumStuntJump;
    int16 iNumTimeCyclesMod;
    int16 iNumPath;
    CFileObjectInstance* pObjectInstances;
    void* pMultiBuildings;
    void* pZones;
    void* pCullZones;
    void* pOcclusionVolumes;
    void* pEntryExits;
    void* pGarages;
    void* pPickups;
    void* pCarGenerators;
    void* pStuntJumps;
    void* pTimeCyclesMods;
    void* pPaths;
};

// the longest line LoadLine reads from a data file (ms_line)
#define FILELOADER_LINE_LEN 512

class CFileLoader
{
private:
    static char ms_line[FILELOADER_LINE_LEN];

public:
    static void LoadObjectTypes(const char* pFilename);
    static void LoadScene(const char* pFilename);
    static void LoadLevel(const char* pDatFilename);
    static void LoadCollisionFromDatFile(uint32);
    static void LoadAtomicFile(const char* pFilename);
    static void LoadClumpFile(const char* pFilename);
    static rw::TexDictionary* LoadTexDictionary(const char* pFilename);
    static void AddTexDictionaries(rw::TexDictionary* pMasterTxd, rw::TexDictionary* pTxd);
    static bool LoadAtomicFile(rw::Stream* pStream, uint32 index);
    static bool LoadClumpFile(rw::Stream* pStream, uint32 index);
    static bool LoadCollisionFile(uint8* pBuffer, uint32 size, uint8 level);
    static void LoadCollisionFile(const char* pFilename, uint8 level);
    static bool LoadCollisionFileFirstTime(uint8* pBuffer, uint32 size, uint8 level);
    static char* LoadLine(uint8** ppData, int32& size);
    static void LoadCollisionModel(uint8* p, CColModel& colModel, const char* pColModelName);
    static void LoadCollisionModelVer2(uint8* pData, uint32 size, CColModel& colModel, const char* pColModelName);
    static void LoadCollisionModelVer3(uint8* pData, uint32 size, CColModel& colModel, const char* pColModelName);
    static void LoadCollisionModelVer4(uint8* pData, uint32 size, CColModel& colModel, const char* pColModelName);
    static char* LoadLine(s_native fid);

private:
    static rw::Atomic* FindRelatedModelInfoCB(rw::Atomic* pAtomic, void* data);
    static rw::Atomic* SetRelatedModelInfoCB(rw::Atomic* pAtomic, void* data);
    static int32 LoadObject(const char* pLine);
    static int32 LoadTimeObject(const char* pLine);
    static int32 LoadMLO(const char* pLine);
    static int32 LoadWeaponObject(const char* pLine);
    static int32 LoadAnimatedClumpObject(const char* pLine);
    static int32 LoadClumpObject(const char* pLine);
    static int32 LoadVehicleObject(const char* pLine);
    static int32 LoadPedObject(const char* pLine);
    static void LoadXtraCompsObject(const char* pLine);
    static void LoadGarage(const char* pLine);
    static void LoadEntryExit(const char* pLine);
    static void Load2dEffect(const char* pLine);
    static void LoadTXDParent(const char* pLine);
    static void LoadCullZone(const char* pLine);
    static void LoadOcclusionVolume(const char* pLine, const char* pFilename);
    static void LoadAudioZone(const char* pLine);

public:
    static CEntity* LoadObjectInstance(const char* pLine);
    static CEntity* LoadObjectInstance(CFileObjectInstance* pObject, const char* pName);
    static void LoadZone(const char* pLine);
    static void LoadTimeCyclesModifier(const char* pLine);
};

// a frame name's object name, and whether it's a damage model
void GetNameAndDamage(const char* pName, char* pObjName, bool& bIsDamageModel);
