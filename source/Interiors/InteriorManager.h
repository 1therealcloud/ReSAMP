// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "../Effects/fxList.h"
#include "../Maths/Rect.h"
#include "../Maths/Vector.h"
#include "Interior.h"
#include "InteriorGroup.h"

class C2dEffect;
class CEntity;
class CEntryExit;
class CVector;
class InteriorGroup_c;
class Interior_c;

// the interior manager's interiors and groups, an interior effect's 2d effects, and the effects InteriorManager_c::Update looks at
#define MAX_INTERIORS 8                 // real name unknown
#define MAX_INTERIOR_GROUPS 8           // real name unknown
#define MAX_INTERIOR_EFFECT_PARTS 8     // real name unknown
#define MAX_VISIBLE_INTERIOR_EFFECTS 32 // real name unknown

typedef struct
{
    CEntity* pEntity;
    int32 numEffects;
    C2dEffect* pEffects[MAX_INTERIOR_EFFECT_PARTS];
    int32 effectIds[MAX_INTERIOR_EFFECT_PARTS];
    float distSq;
    bool culled;
} InteriorEffectInfo_t;

class InteriorManager_c
{
    // not in the DWARF (friends never are): the groups read the ped lists
    friend class InteriorGroup_c;
    friend class Interior_c;

    Interior_c m_interiors[MAX_INTERIORS];
    List_c m_interiorPool;
    InteriorGroup_c m_interiorGroups[MAX_INTERIOR_GROUPS];
    List_c m_interiorGroupList;
    List_c m_interiorGroupPool;
    CEntryExit* m_pEntryExit;
    bool m_freeze;
    bool m_active;
    int32 m_timeLastPickupsGenerated;

public:
    bool Init();
    void Exit();
    bool Update();
    void Activate(bool active);
    bool GetBoundingBox(CEntity* pEntity, CVector* pCorners);
    void SetEntryExitPtr(CEntryExit* pEntryExit);
    Interior_c* GetInteriorFromPool();
    void ReturnInteriorToPool(Interior_c* pInterior);

private:
    int32 GetVisibleEffects(InteriorEffectInfo_t* pInteriorEffectInfos, int32 maxSize);
    bool IsInteriorEffectVisible(C2dEffect* pEffect, CEntity* pEntity);
    void AddSameGroupEffectInfos(InteriorEffectInfo_t* pInteriorEffectInfo, int32 maxSize);
    void PruneVisibleEffects(InteriorEffectInfo_t* pInteriorEffectInfos, int32 numInfos, int32 reqdNumInfos, float maxDist);
};

// defined in InteriorManager.cpp
extern InteriorManager_c g_interiorMan;
