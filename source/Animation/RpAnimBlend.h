// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"


// RpAnimBlendClumpInitSkinned's table of a skin's bone positions. Real name unknown: Android has the literal
#define MAX_SKIN_BONE_POSITIONS 64

struct RpHAnimBlendInterpFrame
{
    rw::Quat q;
    rw::V3d t;
};

// Defined in RpAnimBlendClump.cpp; which header declares it isn't in the DWARF (this one, unconfirmed)
void RpAnimBlendClumpRemoveAllAssociations(rw::Clump* pClump);
void RpAnimBlendClumpRemoveAssociations(rw::Clump* pClump, uint32 flag);
struct AnimBlendFrameData* RpAnimBlendClumpFindFrame(rw::Clump* pClump, const char* pName);
struct AnimBlendFrameData* RpAnimBlendClumpFindBone(rw::Clump* pClump, uint32 boneTag);
struct AnimBlendFrameData* RpAnimBlendClumpFindFrameFromHashKey(rw::Clump* pClump, uint32 key);
void RpAnimBlendAllocateData(rw::Clump* pClump);
void RpAnimBlendClumpInit(rw::Clump* pClump);
void RpAnimBlendClumpFillFrameArray(rw::Clump* pClump, struct AnimBlendFrameData** ppFrameArray);
bool RpAnimBlendClumpIsInitialized(rw::Clump* pClump);
void RpAnimBlendClumpSetBlendDeltas(rw::Clump* pClump, uint32 flags, float fBlendDelta);
class CAnimBlendAssociation;
CAnimBlendAssociation* RpAnimBlendClumpGetAssociation(rw::Clump* pClump, const char* pName);
CAnimBlendAssociation* RpAnimBlendClumpGetFirstAssociation(rw::Clump* pClump);
CAnimBlendAssociation* RpAnimBlendClumpExtractAssociations(rw::Clump* pClump);
void RpAnimBlendClumpGiveAssociations(rw::Clump* pClump, CAnimBlendAssociation* pAnims);
CAnimBlendAssociation* RpAnimBlendClumpGetFirstAssociation(rw::Clump* pClump, uint32 flag);
CAnimBlendAssociation* RpAnimBlendGetNextAssociation(CAnimBlendAssociation* pAssociation);
CAnimBlendAssociation* RpAnimBlendGetNextAssociation(CAnimBlendAssociation* pAssociation, uint32 flag);
CAnimBlendAssociation* RpAnimBlendClumpGetAssociation(rw::Clump* pClump, uint32 id);
class CAnimBlendHierarchy;
CAnimBlendAssociation* RpAnimBlendClumpGetAssociation(rw::Clump* pClump, bool bStopFunctionConfusion, CAnimBlendHierarchy* pHierarchy);
CAnimBlendAssociation* RpAnimBlendClumpGetMainAssociation(rw::Clump* pClump, CAnimBlendAssociation** pp2ndAnim, float* pBlendVal2nd);
CAnimBlendAssociation* RpAnimBlendClumpGetMainPartialAssociation(rw::Clump* pClump);
// Defined in AnimBlendUpdate.cpp; that this header declares it is unconfirmed
void RpAnimBlendClumpUpdateAnimations(rw::Clump* pClump, float timeStep, bool bOnScreen);
rw::Animation* RpAnimBlendCreateAnimationForHierarchy(rw::HAnimHierarchy* pHierarchy);

// Defined in RpAnimBlend.cpp; that this header declares it is unconfirmed
extern int32 ClumpOffset;
rw::bool32 RpAnimBlendPluginAttach();

class CAnimBlendClumpData;
#define RPANIMBLENDCLUMPDATA(clump) (PLUGINOFFSET(CAnimBlendClumpData*, clump, ClumpOffset))
// the clump's CAnimBlendClumpData itself. libGTASA's rows put all of a `*RPANIMBLENDCLUMPDATA(c)` read (the slot's
// address and its load) at one column, the dereference's, where the two written out have a column each: a macro
// (#2777). real name unknown: named after the slot's macro
#define RPANIMBLENDCLUMPDATAPTR(clump) (*RPANIMBLENDCLUMPDATA(clump))
