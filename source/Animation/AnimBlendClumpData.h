// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "List.h"


struct RpHAnimBlendInterpFrame;
struct AnimBlendFrameData;

typedef void (*AnimBlendFrameCallback)(AnimBlendFrameData*, void*);

// AnimBlendFrameData::Flags bits: not in the DWARF (macros?); names ours, not the original's (unconfirmed), as Android
// has them. On frame 0, ANIMFRAME_COMPRESSED says the clump's animations run compressed (a cutscene's)
#define ANIMFRAME_IGNORE_ROTATION 0x2
#define ANIMFRAME_IGNORE_TRANSLATION 0x4
#define ANIMFRAME_VELOCITY_EXTRACTION 0x8
#define ANIMFRAME_VELOCITY_EXTRACTION_3D 0x10
#define ANIMFRAME_UPDATED_OFFSCREEN 0x20
#define ANIMFRAME_COMPRESSED 0x40
#define ANIMFRAME_UPDATED 0x80

// the frame data array and an association's node array are allocated on a 64-byte (cache line) boundary, their sizes
// rounded up to it. Real name unknown: Android has the literal
#define ANIM_BLEND_ALIGNMENT 64

struct AnimBlendFrameData
{
    int8 Flags;
    union
    {
        rw::V3d posn;
        rw::V3d bonePosition;
    };
    union
    {
        rw::Frame* pFrame;
        RpHAnimBlendInterpFrame* pStdKeyFrame;
    };
    int32 boneTag;
};

class CAnimBlendAssociation;
class CAnimBlendHierarchy;

class CAnimBlendClumpData
{
    // not in the DWARF (friends never are): RpAnimBlendClump.cpp walks the association list
    friend CAnimBlendAssociation* RpAnimBlendClumpAddAssociation(rw::Clump* pClump, CAnimBlendAssociation* pAssociation, uint32 PlayFlags, float fStartTime, float fBlendAmount);
    friend void RpAnimBlendClumpSetBlendDeltas(rw::Clump* pClump, uint32 flag, float delta);
    friend void RpAnimBlendClumpRemoveAssociations(rw::Clump* pClump, uint32 flag);
    friend CAnimBlendAssociation* RpAnimBlendClumpGetAssociation(rw::Clump* pClump, const char* pName);
    friend CAnimBlendAssociation* RpAnimBlendClumpGetAssociation(rw::Clump* pClump, uint32 id);
    friend CAnimBlendAssociation* RpAnimBlendClumpGetAssociation(rw::Clump* pClump, bool bStopFunctionConfusion, CAnimBlendHierarchy* pHierarchy);
    friend CAnimBlendAssociation* RpAnimBlendClumpGetMainAssociation(rw::Clump* pClump, CAnimBlendAssociation** pp2ndAnim, float* pBlendVal2nd);
    friend CAnimBlendAssociation* RpAnimBlendClumpGetMainPartialAssociation(rw::Clump* pClump);
    friend CAnimBlendAssociation* RpAnimBlendClumpGetMainAssociation_N(rw::Clump* pClump, int32 N);
    friend CAnimBlendAssociation* RpAnimBlendClumpGetMainPartialAssociation_N(rw::Clump* pClump, int32 N);
    friend CAnimBlendAssociation* RpAnimBlendClumpGetFirstAssociation(rw::Clump* pClump, uint32 flag);
    friend CAnimBlendAssociation* RpAnimBlendClumpGetFirstAssociation(rw::Clump* pClump);
    friend void RpAnimBlendClumpUpdateAnimations(rw::Clump* pClump, float timeStep, bool bOnScreen);
    friend void RpAnimBlendClumpPauseAllAnimations(rw::Clump* pClump);
    friend void RpAnimBlendClumpUnPauseAllAnimations(rw::Clump* pClump);
    friend int32 RpAnimBlendClumpGetNumAssociations(rw::Clump* pClump);
    friend int32 RpAnimBlendClumpGetNumPartialAssociations(rw::Clump* pClump);
    friend int32 RpAnimBlendClumpGetNumNonPartialAssociations(rw::Clump* pClump);
    friend CAnimBlendAssociation* RpAnimBlendClumpExtractAssociations(rw::Clump* pClump);
    friend void RpAnimBlendClumpGiveAssociations(rw::Clump* pClump, CAnimBlendAssociation* pAssociations);

    ListLink m_list;
    union
    {
        int32 m_numFrames;
        int32 m_numBones;
    };
    float* m_pExtractedVelocity;
    AnimBlendFrameData* m_pFrameDataArray;

public:
    // throw(): RpAnimBlendAllocateData's `new CAnimBlendClumpData` (4d5f50) has no exception handling in the original,
    // the only function in the game missing the EH /GX would give it (#533's scan of all 366 units); this may well be
    // the original's own spelling, and stands in for a per-file /GX- otherwise (maintainer, 2026-11-19)
    CAnimBlendClumpData() throw();
    ~CAnimBlendClumpData();
    void SetNumberOfBones(int32 num);
    int32 GetNumberOfBones()
    {
        return m_numBones;
    }
    // inline (AnimBlendClumpData.h:93): RpAnimBlendClumpInit's copy calls SetNumberOfBones
    void SetNumberOfFrames(int32 num)
    {
        SetNumberOfBones(num);
    }
    // The inline body isn't in the DWARF; from its users (IKChain_c::Init)
    AnimBlendFrameData* GetFrameDataArray()
    {
        return m_pFrameDataArray;
    }
    void ForAllFrames(AnimBlendFrameCallback cb, void* pData);
    // SetVelocityPtr to GetList in libGTASA's DWARF order (AnimBlendClumpData.h:102-107), as AnimBlendUpdate.obj's
    // copies of GetVelocityPtr and GetList are in the original (4d1370, 4d1380)
    void SetVelocityPtr(float* pVelocity)
    {
        m_pExtractedVelocity = pVelocity;
    }
    float* GetVelocityPtr()
    {
        return m_pExtractedVelocity;
    }
    ListLink* GetList()
    {
        return &m_list;
    }
};
