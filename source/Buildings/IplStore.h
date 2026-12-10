#pragma once

#include "../Core/dma.h"
#include "../Maths/Rect.h"
#include "../Templates/Pool.h"

class CEntity;
class CQuadTreeNode;
class CVector;

// an IPL's name (IplDef's name), the 0 included
#define IPLDEF_NAME_LENGTH 18

typedef struct
{
    CRect bb;
    char name[IPLDEF_NAME_LENGTH];
    int16 firstBuilding;
    int16 lastBuilding;
    int16 firstDummy;
    int16 lastDummy;
    int16 staticIplIndex;
    bool interior;
    bool loaded;
    bool required;
    bool ignore;
    bool ignoreWhenDeleted;
    bool largeIpl;
} IplDef;

class CIplStore
{
public:
    static bool Save();
    static bool Load();
    static CPool<IplDef, IplDef>* ms_pPool;

private:
    static CQuadTreeNode* ms_pQuadTree;
    static bool m_onlyBB;

public:
    static void Initialise();
    static void Shutdown();
    // MAX_IPLDEFS (ColAccel.h, which this header doesn't include)
    static int32 GetSize()
    {
        return 256;
    }
    static int32 AddIplSlot(const char* pName);
    static void RemoveIplSlot(int32 index);
    static bool IsValidSlot(int32 index)
    {
        return ms_pPool->GetSlot(index) != NULL;
    }
    static bool IsLoaded(int32);
    static bool IsIgnored(int32 index)
    {
        IplDef* pIplDef = ms_pPool->GetSlot(index);
        return pIplDef->ignore;
    }
    static int32 FindIplSlot(const char* pName);
    static bool LoadIpl(int32 index, uint8* pData, int32 size);
    static bool LoadIplBoundingBox(int32 index, uint8* pData, int32 size);
    static void RemoveIpl(int32 index);
    static void IncludeEntity(int32 index, CEntity* pEntity);
    static int32 GetFirstBuilding(int32);
    static int32 GetLastBuilding(int32);
    static int32 GetFirstDummy(int32);
    static int32 GetLastDummy(int32);
    static void EnableDynamicStreaming(int32 index, bool bEnable);
    static int32 SetupRelatedIpls(const char* pFilename, int32 index, CEntity** ppLoadedBuildingsArray);
    static void RemoveRelatedIpls(int32 index);
    static CRect& GetBoundingBox(int32 index);
    static void LoadIpls(CVector posn, bool bLoadScene);
    static void EnsureIplsAreInMemory(const CVector& posn);
    static void AddIplsNeededAtPosn(const CVector& posn);
    static void RemoveAllIpls();
    static void LoadAllRemainingIpls();
    static void RequestIplAndIgnore(int32 index);
    static CEntity** GetIplEntityIndexArray(int32 ipl);
    static int32 GetNewIplEntityIndexArray(int32 size);

private:
    static void SetIplsRequired(const CVector& posn, int32 areaCode);
};
