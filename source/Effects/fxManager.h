// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "fxList.h"
#include "fxMem.h"
#include "fxSystem.h"


// names ours, not the original's (unconfirmed)
#define FX_NUM_TEMP_MATRICES 8        // FxRwMatrixCreate's matrices
#define FX_NUM_EMITTER_PARTICLES 1000 // the particles all emitters share
// a random float in [-1, 1), as the effects write it (needs rand from stdlib.h). Its own parentheses are what
// FxInfoNoise_c::GetValue and FxInfoJitter_c::GetValue need (#1766), and the other matched users take it too; the
// product's own parentheses are what FxEmitter_c::CreateParticle (4a2580) and FxInfoGroundCollide_c::GetValue (4a7100),
// both matched now, need: Android's `(rand() % 10000) * 0.0002f - 1.0f` leaves them 33 bytes off
#define FX_RAND_SIGNED() (((rand() % 10000) * 0.0002f) - 1.0f)

class FxEmitterPrt_c;
class Particle_c;

// 0xbc bytes: FxSphere_c::operator new takes g_fxMan.m_fxMemPool at 0xac
class FxManager_c
{
    // the particles come from, and go back to, the manager
    friend class FxEmitterBP_c;
    friend class FxEmitter_c;
    // the wind's direction and strength are the manager's
    friend class FxInfoWind_c;

    List_c m_fxSystemBPList;
    List_c m_fxSystemList;
    FxEmitterPrt_c* m_emitterParticles;
    List_c m_emitterParticleList;
    int32 m_txdIndex;
    rw::V3d* m_windDir;
    float* m_windStrength;
    FxFrustumInfo_c m_frustumInfo;
    int32 m_currTempMatrix;
    // a stack: FxRwMatrixCreate takes the next, FxRwMatrixDestroy gives back the last
    rw::Matrix* m_pFxMatrices[FX_NUM_TEMP_MATRICES];

public:
    FxMemoryPool_c m_fxMemPool;
    bool m_foundHeatHazeInfo;
    FxManager_c();
    ~FxManager_c();
    bool Init();
    void Exit();
    void Update(rw::Camera* camPtr, float deltaTime);
    void Render(rw::Camera* camPtr, bool doHeatHaze);
    bool LoadFxProject(char* filename);
    FxSystem_c* CreateFxSystem(char* bpName, rw::Matrix* offsetMat, rw::Matrix* parentMat, bool forceCreation);
    FxSystem_c* CreateFxSystem(char* bpName, rw::V3d* offsetPos, rw::Matrix* parentMat, bool forceCreation);
    FxSystem_c* CreateFxSystem(FxSystemBP_c* fxSysBPPtr, rw::Matrix* offsetMat, rw::Matrix* parentMat, bool forceCreation);
    FxSystem_c* CreateFxSystem(FxSystemBP_c* fxSysBPPtr, rw::V3d* offsetPos, rw::Matrix* parentMat, bool forceCreation);
    void DestroyFxSystem(FxSystem_c* fxSysPtr);
    void DestroyAllFxSystems();
    FxSystemBP_c* FindFxSystemBP(char* name);
    void SetWindData(rw::V3d* dir, float* strength);
    FxFrustumInfo_c* GetFrustumInfo();
    rw::Matrix* FxRwMatrixCreate();
    void FxRwMatrixDestroy(rw::Matrix* pTempMatrix);

private:
    bool ShouldCreate(FxSystemBP_c* fxSysBPPtr, rw::Matrix* offsetMat, rw::Matrix* parentMat, bool forceCreation);
    FxSystemBP_c* LoadFxSystemBP(char* filename, s_native fileId);
    Particle_c* GetParticle(int8 primType);
    void ReturnParticle(FxEmitterPrt_c* prtPtr);
    void CalcFrustumInfo(rw::Camera* camPtr);
    void FreeUpParticle();
};

extern FxManager_c g_fxMan;
