#include "AESoundManager.h"

#include "../Collision/ColPoint.h"
#include "../Collision/SurfaceTable.h"
#include "../Core/Maths/Maths.h"
#include "../Core/Threading/JobManager.h"
#include "../Core/Timer.h"
#include "../GUI/Menu/ExtraSettings.h"
#include "../ModelInfo/ModelIds.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Peds/Player.h"
#include "../Vehicles/Vehicle.h"
#include "../World/Camera/Camera.h"
#include "../World/Entity/Entity.h"
#include "../World/Weather/Weather.h"
#include "../World/World.h"
#include "AEAudioEnvironment.h"
#include "Entities/AEAudioEntity.h"
#include "Hardware/AEAudioHardware.h"
#include "Hardware/AEAudioUtility.h"

#include <tracy/Tracy.hpp>

static const float AE_SLOW_MO_FREQ_SCALING_FACTOR = 0.5f;

CAESoundManager AESoundManager;

CAESound::CAESound(int16 BankSlotID, int16 SoundID, CAEAudioEntity* pAudioEntity, CVector Position, float Volume, float RollOffFactor, float RelativeFrequency, float Doppler,
                   uint8 FrameDelay, uint16 Environment, float FrequencyVariance)
{
    m_BankSlotID = BankSlotID;
    m_SoundID = SoundID;
    m_pAudioEntity = pAudioEntity;
    m_pPhysicalEntity = NULL;

    m_ClientVariable = -1.0f;
    m_AudioEvent = -1;

    m_FramePositionLastUpdated = 0;
    m_PositionLastFrame = CVector(0.0f, 0.0f, 0.0f);
    SetPosition(Position);
    m_EmittedVolume = Volume;
    m_RollOffFactor = RollOffFactor;
    m_RelativeFrequency = RelativeFrequency;
    m_Doppler = Doppler;
    m_FrameDelay = FrameDelay;
    m_nDelay = 0;
    m_fGainHF = 1.0f;
    m_bOutside = false;
    m_Environment = Environment;
    m_FrequencyVariance = FrequencyVariance;

    m_bCurrentlyInUse = TRUE;
    m_bPhysicallyPlaying = FALSE;
    m_nPlayTime = 0;
    m_ListenerVolume = AE_VOLUME_SILENT;
    m_RelativePlaybackFrequency = 1.0f;

    m_fHeadroom = 0.0f;

    m_nLength = -1;
}

CAESound::CAESound(CAESound& CS)
{
    m_BankSlotID = CS.m_BankSlotID;
    m_SoundID = CS.m_SoundID;
    m_pAudioEntity = CS.m_pAudioEntity;

    m_AudioEvent = CS.m_AudioEvent;
    m_ClientVariable = CS.m_ClientVariable;
    m_EmittedVolume = CS.m_EmittedVolume;
    m_RollOffFactor = CS.m_RollOffFactor;
    m_RelativeFrequency = CS.m_RelativeFrequency;
    m_FrequencyVariance = CS.m_FrequencyVariance;
    m_Position = CS.m_Position;
    m_PositionLastFrame = CS.m_PositionLastFrame;
    m_FramePositionLastUpdated = CS.m_FramePositionLastUpdated;
    m_TimePositionUpdated = CS.m_TimePositionUpdated;
    m_TimeLastPositionUpdated = CS.m_TimeLastPositionUpdated;
    m_fDistanceFromCamera = CS.m_fDistanceFromCamera;
    m_fDistanceFromCameraLastFrame = CS.m_fDistanceFromCameraLastFrame;
    m_Doppler = CS.m_Doppler;
    m_FrameDelay = CS.m_FrameDelay;
    m_nDelay = CS.m_nDelay;
    m_fGainHF = CS.m_fGainHF;
    m_bOutside = CS.m_bOutside;
    m_Environment = CS.m_Environment;
    m_bCurrentlyInUse = CS.m_bCurrentlyInUse;
    m_nPlayTime = CS.m_nPlayTime;
    m_bPhysicallyPlaying = CS.m_bPhysicallyPlaying;
    m_ListenerVolume = CS.m_ListenerVolume;
    m_RelativePlaybackFrequency = CS.m_RelativePlaybackFrequency;
    m_bRequestedStopped = CS.m_bRequestedStopped;
    m_fHeadroom = CS.m_fHeadroom;
    m_nLength = CS.m_nLength;

    m_pPhysicalEntity = NULL;

    if (CS.GetpPhysicalEntity())
    {
        m_pPhysicalEntity = CS.GetpPhysicalEntity();

        REGISTER_REFERENCE(CS.GetpPhysicalEntity(), &m_pPhysicalEntity);
    }
}

CAESound::~CAESound()
{
    UnregisterWithPhysicalEntity();
}

CAESound& CAESound::operator=(CAESound& CS)
{
    if (this == &CS)
        return *this;

    UnregisterWithPhysicalEntity();

    m_BankSlotID = CS.m_BankSlotID;
    m_SoundID = CS.m_SoundID;
    m_pAudioEntity = CS.m_pAudioEntity;

    m_AudioEvent = CS.m_AudioEvent;
    m_ClientVariable = CS.m_ClientVariable;
    m_EmittedVolume = CS.m_EmittedVolume;
    m_RollOffFactor = CS.m_RollOffFactor;
    m_RelativeFrequency = CS.m_RelativeFrequency;
    m_FrequencyVariance = CS.m_FrequencyVariance;
    m_Position = CS.m_Position;
    m_PositionLastFrame = CS.m_PositionLastFrame;
    m_FramePositionLastUpdated = CS.m_FramePositionLastUpdated;
    m_TimePositionUpdated = CS.m_TimePositionUpdated;
    m_TimeLastPositionUpdated = CS.m_TimeLastPositionUpdated;
    m_fDistanceFromCamera = CS.m_fDistanceFromCamera;
    m_fDistanceFromCameraLastFrame = CS.m_fDistanceFromCameraLastFrame;
    m_Doppler = CS.m_Doppler;
    m_FrameDelay = CS.m_FrameDelay;
    m_nDelay = CS.m_nDelay;
    m_fGainHF = CS.m_fGainHF;
    m_bOutside = CS.m_bOutside;
    m_Environment = CS.m_Environment;
    m_bCurrentlyInUse = CS.m_bCurrentlyInUse;
    m_nPlayTime = CS.m_nPlayTime;
    m_bPhysicallyPlaying = CS.m_bPhysicallyPlaying;
    m_ListenerVolume = CS.m_ListenerVolume;
    m_RelativePlaybackFrequency = CS.m_RelativePlaybackFrequency;
    m_bRequestedStopped = CS.m_bRequestedStopped;
    m_fHeadroom = CS.m_fHeadroom;
    m_nLength = CS.m_nLength;

    m_pPhysicalEntity = NULL;

    if (CS.GetpPhysicalEntity())
    {
        m_pPhysicalEntity = CS.GetpPhysicalEntity();

        REGISTER_REFERENCE(CS.GetpPhysicalEntity(), &m_pPhysicalEntity);
    }

    return *this;
}

void CAESound::Initialise(int16 BankSlotID, int16 SoundID, CAEAudioEntity* pAudioEntity, CVector Position, float Volume, float RollOffFactor, float RelativeFrequency,
                          float Doppler, uint8 FrameDelay, uint16 Environment, float FrequencyVariance, int16 PlayTime)
{
    m_BankSlotID = BankSlotID;
    m_SoundID = SoundID;

    m_pAudioEntity = pAudioEntity;
    UnregisterWithPhysicalEntity();

    m_AudioEvent = -1;
    m_ClientVariable = -1.0f;

    m_EmittedVolume = Volume;
    m_RollOffFactor = RollOffFactor;

    m_RelativeFrequency = RelativeFrequency;
    m_FrequencyVariance = FrequencyVariance;

    m_PositionLastFrame = CVector(0.0f, 0.0f, 0.0f);
    m_FramePositionLastUpdated = 0;
    SetPosition(Position);

    m_Doppler = Doppler;
    m_FrameDelay = FrameDelay;
    m_nDelay = 0;
    m_fGainHF = 1.0f;
    m_bOutside = false;
    m_Environment = Environment;

    m_bCurrentlyInUse = TRUE;
    m_nPlayTime = PlayTime;

    m_bPhysicallyPlaying = FALSE;
    m_ListenerVolume = AE_VOLUME_SILENT;

    m_RelativePlaybackFrequency = 1.0f;

    m_bRequestedStopped = FALSE;

    m_fHeadroom = 0.0f;

    m_nLength = -1;
}

void CAESound::NewVPSLentry()
{
    SetCurrentlyInUse(TRUE);
    SetPhysicallyPlaying(FALSE);
    SetRequestedStopped(FALSE);
    SetAudioHardwareAware(FALSE);

    m_fHeadroom = AEAudioHardware.GetSoundHeadroom(m_SoundID, m_BankSlotID);

    CalculateFrequency();
}

void CAESound::UpdateParameters(int16 PlayTime)
{
    if (GetLifespanTiedToPhysicalEntity())
    {
        if (m_pPhysicalEntity)
        {
            SetPosition(m_pPhysicalEntity->GetPosition());
        }
        else
        {
            StopSound();
        }
    }

    if (GetRequestUpdates())
    {
        if (m_pAudioEntity)
        {
            m_pAudioEntity->UpdateParameters(this, PlayTime);
            UpdateFrequency();
        }
    }
}

void CAESound::RegisterWithPhysicalEntity(CEntity* pPhysicalEntity)
{
    UnregisterWithPhysicalEntity();

    if (pPhysicalEntity)
    {
        m_pPhysicalEntity = pPhysicalEntity;

        REGISTER_REFERENCE(m_pPhysicalEntity, &m_pPhysicalEntity);
    }
}

void CAESound::UnregisterWithPhysicalEntity()
{
    if (m_pPhysicalEntity)
    {
        m_pPhysicalEntity->CleanUpOldReference(&m_pPhysicalEntity);
        m_pPhysicalEntity = NULL;
    }
}

void CAESound::StopSound()
{
    SetRequestedStopped(TRUE);
    m_nDelay = 0;
    UnregisterWithPhysicalEntity();
}

void CAESound::StopSoundAndForget()
{
    SetRequestedStopped(TRUE);
    m_nDelay = 0;
    SetIndividualEnvironment(SOUND_REQUEST_UPDATES, FALSE);
    m_pAudioEntity = NULL;
    UnregisterWithPhysicalEntity();
}

void CAESound::SetPosition(CVector position)
{
    CVector PositionRelativeToCamera;

    if (m_FramePositionLastUpdated == 0)
    {
        m_PositionLastFrame = position;
        m_Position = position;

        m_fDistanceFromCamera = (position - TheCamera.GetPosition()).Magnitude();

        m_fDistanceFromCameraLastFrame = m_fDistanceFromCamera;

        m_FramePositionLastUpdated = CTimer::m_FrameCounter;
        m_TimeLastPositionUpdated = m_TimePositionUpdated = CTimer::GetTimeInMilliseconds();
    }
    else if (CTimer::m_FrameCounter != m_FramePositionLastUpdated)
    {
        m_PositionLastFrame = m_Position;
        m_fDistanceFromCameraLastFrame = m_fDistanceFromCamera;
        m_TimeLastPositionUpdated = m_TimePositionUpdated;

        m_Position = position;

        m_fDistanceFromCamera = (position - TheCamera.GetPosition()).Magnitude();

        m_FramePositionLastUpdated = CTimer::m_FrameCounter;
        m_TimePositionUpdated = CTimer::GetTimeInMilliseconds();
    }
    else
    {
        m_Position = position;

        m_fDistanceFromCamera = (position - TheCamera.GetPosition()).Magnitude();

        m_TimePositionUpdated = CTimer::GetTimeInMilliseconds();
    }
}

bool CAESound::GetUncancellable()
{
    if (m_Environment & SOUND_UNCANCELLABLE)
        return TRUE;
    return FALSE;
}

bool CAESound::GetFrontEnd()
{
    if (m_Environment & SOUND_FRONT_END)
        return TRUE;
    return FALSE;
}

bool CAESound::GetRequestUpdates()
{
    if (m_Environment & SOUND_REQUEST_UPDATES)
        return TRUE;
    return FALSE;
}

bool CAESound::GetUnpausable()
{
    if (m_Environment & SOUND_UNPAUSABLE)
        return TRUE;
    return FALSE;
}

bool CAESound::GetPlayPhysically()
{
    if (m_Environment & SOUND_PLAY_PHYSICALLY)
        return TRUE;
    return FALSE;
}

bool CAESound::GetStartPercentage()
{
    if (m_Environment & SOUND_START_PERCENTAGE)
        return TRUE;
    return FALSE;
}

bool CAESound::GetMusicMastered()
{
    if (m_Environment & SOUND_MUSIC_MASTERED)
        return TRUE;
    return FALSE;
}

bool CAESound::GetLifespanTiedToPhysicalEntity()
{
    if (m_Environment & SOUND_LIFESPAN_TIED_TO_PHYSICAL_ENTITY)
        return TRUE;
    return FALSE;
}

bool CAESound::GetUnduckable()
{
    if (m_Environment & SOUND_UNDUCKABLE)
        return TRUE;
    return FALSE;
}

bool CAESound::GetUncompressable()
{
    if (m_Environment & SOUND_UNCOMPRESSABLE)
        return TRUE;
    return FALSE;
}

bool CAESound::GetRolledOff()
{
    if (m_Environment & SOUND_ROLLED_OFF)
        return TRUE;
    return FALSE;
}

bool CAESound::GetSmoothDucking()
{
    if (m_Environment & SOUND_SMOOTH_DUCKING)
        return TRUE;
    return FALSE;
}

bool CAESound::GetForcedFront()
{
    if (m_Environment & SOUND_FORCED_FRONT)
        return TRUE;
    return FALSE;
}

void CAESound::SetIndividualEnvironment(uint16 environment, bool tf)
{
    if (tf)
        m_Environment = m_Environment | environment;
    else
        m_Environment = m_Environment & (~environment);
}

void CAESound::SoundHasFinished()
{
    UpdateParameters(-1);

    m_bCurrentlyInUse = FALSE;

    UnregisterWithPhysicalEntity();

    m_bPhysicallyPlaying = FALSE;
    m_nPlayTime = 0;
}

void CAESound::UpdatePlayTime(int16 VirtualChannelSoundLength, int16 VirtualChannelSoundLoopStartTime, int16 TimeElapsed)
{
    SetLength(VirtualChannelSoundLength);

    if (m_bPhysicallyPlaying)
        return;

    if (GetRequestedStopped())
    {
        m_nPlayTime = -1;
        return;
    }

    m_nPlayTime = m_nPlayTime + m_RelativePlaybackFrequency * TimeElapsed;

    if (m_nPlayTime >= VirtualChannelSoundLength)
    {
        if (VirtualChannelSoundLoopStartTime == -1)
        {
            m_nPlayTime = -1;
        }
        else
        {
            m_nPlayTime = VirtualChannelSoundLoopStartTime + (m_nPlayTime % VirtualChannelSoundLength);
        }
    }
}

void CAESound::CalculateVolume()
{
    float Distance;
    float NormalisedDistance;
    CVector RelativePosition;

    if (GetFrontEnd())
    {
        m_ListenerVolume = GetEmittedVolume();
    }
    else
    {
        GetRelativePosition(&RelativePosition);
        Distance = RelativePosition.Magnitude();
        NormalisedDistance = Distance / GetRollOffFactor();
        m_ListenerVolume =
            GetEmittedVolume() + CAEAudioEnvironment::GetDistanceAttenuation(NormalisedDistance) + CAEAudioEnvironment::GetDirectionalMikeAttenuation(RelativePosition);
    }

    m_ListenerVolume -= GetHeadroom();
}

void CAESound::GetRelativePosition(CVector* pRelativePosition)
{
    if (!GetFrontEnd())
    {
        CAEAudioEnvironment::GetPositionRelativeToCamera(pRelativePosition, GetpPosition());
    }
    else
    {
        *pRelativePosition = *GetpPosition();
    }
}

void CAESound::CalculateFrequency()
{
    if (m_FrequencyVariance > 0.0f && m_FrequencyVariance < m_RelativeFrequency)
    {
        m_RelativePlaybackFrequency = CAEAudioUtility::GetRandomNumberInRange(-1.0f * m_FrequencyVariance, m_FrequencyVariance) + m_RelativeFrequency;
    }
    else
    {
        m_RelativePlaybackFrequency = m_RelativeFrequency;
    }
}

void CAESound::UpdateFrequency()
{
    if (m_FrequencyVariance == 0.0f)
        m_RelativePlaybackFrequency = m_RelativeFrequency;
}

float CAESound::GetRelativePlaybackFrequencyWithDoppler()
{
    if (GetFrontEnd())
        return GetRelativePlaybackFrequency();

    return (CAEAudioEnvironment::GetDopplerRelativeFrequency(GetDistanceFromCameraLastFrame(), GetDistanceFromCamera(), m_TimeLastPositionUpdated, m_TimePositionUpdated,
                                                             GetDoppler()) *
            m_RelativePlaybackFrequency);
}

float CAESound::GetSlowMoFrequencyScalingFactor()
{
    if (GetUnpausable())
        return 1.0f;
    if (CTimer::GetIsSlowMotionActive())
    {
        if (TheCamera.Cams[TheCamera.ActiveCam].Mode != CCam::MODE_CAMERA)
            return AE_SLOW_MO_FREQ_SCALING_FACTOR;
    }
    return 1.0f;
}

bool CAESoundManager::Initialise()
{
    uint16 AvailableChannels;
    int16 i;

    AvailableChannels = AEAudioHardware.GetNumAvailableChannels();
    if (AvailableChannels <= 10)
        return false;

    m_AllocatedPhysicalChannels = AvailableChannels < MAX_VIRTUAL_SOUNDS ? AvailableChannels : MAX_VIRTUAL_SOUNDS;
    m_AudioHardwareHandle = AEAudioHardware.AllocateChannels(m_AllocatedPhysicalChannels);
    if (m_AudioHardwareHandle == -1)
        return false;

    m_PhysicallyPlayingSoundList = new CAEPhysicallyPlayingSound[m_AllocatedPhysicalChannels];
    m_ChannelPosition = new int16[m_AllocatedPhysicalChannels];
    m_PrioritisedSoundList = new tSoundReference[m_AllocatedPhysicalChannels];

    for (i = 0; i < MAX_VIRTUAL_SOUNDS; i++)
    {
        m_VirtuallyPlayingSoundList[i].SetCurrentlyInUse(false);
        m_VirtuallyPlayingSoundList[i].SetPhysicallyPlaying(false);
    }

    for (i = 0; i < m_AllocatedPhysicalChannels; i++)
        m_PhysicallyPlayingSoundList[i].SetSoundReference(-1);

    m_TimeLastCalled = CTimer::GetTimeInMilliseconds();
    m_GamePausedLastFrame = false;
    m_TimeLastCalledUnpaused = 0;
    m_bManualPause = false;
    m_fInCar = 0.0f;

    return true;
}

void CAESoundManager::Terminate()
{
    WaitForService();
    delete[] m_PhysicallyPlayingSoundList;
    delete[] m_ChannelPosition;
    delete[] m_PrioritisedSoundList;

    m_PhysicallyPlayingSoundList = NULL;
    m_ChannelPosition = NULL;
    m_PrioritisedSoundList = NULL;
}

void CAESoundManager::Reset()
{
    WaitForService();
    int16 i;

    for (i = 0; i < MAX_VIRTUAL_SOUNDS; i++)
    {
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse())
        {
            m_VirtuallyPlayingSoundList[i].StopSound();
        }
    }
}

void CAESoundManager::PauseManually(bool On)
{
    WaitForService();
    m_bManualPause = On;
}

// optimisation: a channel's rays every few ms (two a frame at 60 fps) whatever the frame rate, a new sound's at once
static const int32 OCCLUSION_RAY_MS = 8;
static const int32 OCCLUSION_RAYS_MAX = 4;
static const float OCCLUSION_FADE_MS = 200.0f;
// closer there's nothing between, and the ray stops short of the sound, often on a wall or in a door
static const float OCCLUSION_MIN_DISTANCE = 2.0f;
static const float OCCLUSION_END_SHORT = 1.0f;
// behind a wall, -6 db and the highs cut, and under water, everything but the frontend's
static const float OCCLUSION_GAIN = 0.5f;
static const float OCCLUSION_GAIN_HF = 0.15f;
static const float UNDERWATER_GAIN = 0.7f;
static const float UNDERWATER_GAIN_HF = 0.05f;
// a car's, a ped's or a heli's sound as big as it, a big object's no bigger than this
static const float SOUND_MAX_RADIUS = 8.0f;

// how much of the wall's muffling the lighter materials have
static const float OCCLUSION_GLASS = 0.35f;
static const float OCCLUSION_THIN = 0.6f;

static float GetSurfaceOcclusion(uint32 surface)
{
    // poles, the sound goes round them
    if (surface == SURFACE_TYPE_LAMP_POST || surface == SURFACE_TYPE_SCAFFOLD_POLE)
        return 0.0f;
    if (g_surfaceInfos.IsGlass(surface))
        return OCCLUSION_GLASS;
    if (g_surfaceInfos.IsAudioWood(surface) || surface == SURFACE_TYPE_THIN_METAL_SHEET || surface == SURFACE_TYPE_CARDBOARDBOX || surface == SURFACE_TYPE_HEDGE)
        return OCCLUSION_THIN;
    return 1.0f;
}

// 0 to 1 by what's between: buildings and objects but the sound's own. Chain fences let it through
static float GetOcclusion(CAESound* pSound)
{
    CVector camPos = TheCamera.GetPosition();
    CVector toSound = *pSound->GetpPosition() - camPos;
    float distance = toSound.Magnitude();
    if (distance < OCCLUSION_MIN_DISTANCE)
        return 0.0f;
    CWorld::pIgnoreEntity = pSound->GetpPhysicalEntity();
    CVector end = camPos + toSound * ((distance - OCCLUSION_END_SHORT) / distance);
    CColPoint colPoint;
    CEntity* pHit = NULL;
    float occlusion = 0.0f;
    if (CWorld::ProcessLineOfSight(camPos, end, colPoint, pHit, true, false, false, true, false, true, false, false))
    {
        occlusion = GetSurfaceOcclusion(colPoint.GetSurfaceTypeB());
        // a light one may have a wall behind it, which the way back meets first
        if (occlusion < 1.0f && CWorld::ProcessLineOfSight(end, camPos, colPoint, pHit, true, false, false, true, false, true, false, false))
            occlusion = CMaths::Max(occlusion, GetSurfaceOcclusion(colPoint.GetSurfaceTypeB()));
    }
    else if (CWorld::ProcessLineOfSight(camPos, end, colPoint, pHit, true, false, false, true, false, false, false, false) && g_surfaceInfos.IsGlass(colPoint.GetSurfaceTypeB()))
        occlusion = OCCLUSION_GLASS;
    CWorld::pIgnoreEntity = NULL;
    return occlusion;
}

// eased to what the rays of the frames before found
void CAESoundManager::EaseOcclusion()
{
    float step = m_nTimeElapsed / OCCLUSION_FADE_MS;
    for (int32 i = 0; i < m_AllocatedPhysicalChannels; i++)
    {
        tSoundReference ref = m_PhysicallyPlayingSoundList[i].GetSoundReference();
        if (ref == -1 || m_afOcclusionTarget[ref] < 0.0f)
            continue;
        float& occlusion = m_afOcclusion[ref];
        float target = m_afOcclusionTarget[ref];
        occlusion = occlusion < target ? CMaths::Min(occlusion + step, target) : CMaths::Max(occlusion - step, target);
    }
}

// the rays, the main thread's: the world isn't for two to scan. The new sounds waited for theirs to start
void CAESoundManager::UpdateOcclusion()
{
    ZoneScopedN("UpdateOcclusion");

    if (!m_AllocatedPhysicalChannels)
        return;
    for (int32 i = 0; i < m_AllocatedPhysicalChannels; i++)
    {
        if (!(m_nChannelsHeld >> i & 1))
            continue;
        tSoundReference ref = m_PhysicallyPlayingSoundList[i].GetSoundReference();
        m_afOcclusion[ref] = m_afOcclusionTarget[ref] = GetOcclusion(&m_VirtuallyPlayingSoundList[ref]);
        SetChannelLowPass(i);
    }
    if (m_nTimeElapsed > 0)
        m_nOcclusionRayTime += m_nTimeElapsed;
    int32 rays = m_nOcclusionRayTime / OCCLUSION_RAY_MS;
    if (rays >= OCCLUSION_RAYS_MAX)
    {
        rays = OCCLUSION_RAYS_MAX;
        m_nOcclusionRayTime = 0;
    }
    else
        m_nOcclusionRayTime -= rays * OCCLUSION_RAY_MS;
    for (int32 i = 0; i < rays; i++)
    {
        tSoundReference ref = m_PhysicallyPlayingSoundList[m_nNextOcclusionChannel++ % m_AllocatedPhysicalChannels].GetSoundReference();
        if (ref != -1 && !m_VirtuallyPlayingSoundList[ref].GetFrontEnd())
            m_afOcclusionTarget[ref] = GetOcclusion(&m_VirtuallyPlayingSoundList[ref]);
    }
}

// the street from inside a car, and the metres past the car over which it gets so: the car's and its people's own sounds stay
static const float IN_CAR_GAIN = 0.9f;
static const float IN_CAR_GAIN_HF = 0.6f;
static const float IN_CAR_FADE_DISTANCE = 3.0f;
static const float IN_CAR_FADE_MS = 400.0f;

// a car with a roof and doors. The handling's convertible flag is on many that have a roof
static bool IsClosedCar(CVehicle* pVehicle)
{
    if (pVehicle->GetVehicleType() != VEHICLE_TYPE_CAR && pVehicle->GetVehicleType() != VEHICLE_TYPE_MONSTERTRUCK)
        return false;
    if ((pVehicle->pHandling->mFlags & MF_NO_DOORS) || pVehicle->IsOpenTopCar())
        return false;
    switch (pVehicle->GetModelIndex())
    {
        case MODEL_FELTZER:
        case MODEL_WINDSOR:
        case MODEL_TUG:
            return false;
        case MODEL_MESA:
            return pVehicle->CarHasRoof();
    }
    return true;
}

void CAESoundManager::SetChannelLowPass(int32 nChannel)
{
    tSoundReference ref = m_PhysicallyPlayingSoundList[nChannel].GetSoundReference();
    CAESound* pSound = &m_VirtuallyPlayingSoundList[ref];
    float gain = 1.0f, gainHF = pSound->GetGainHF();
    if (!pSound->GetFrontEnd())
    {
        gainHF *= CAEAudioEnvironment::GetAirAbsorption((*pSound->GetpPosition() - TheCamera.GetPosition()).Magnitude());
        if (m_bOcclusion)
        {
            float occlusion = m_afOcclusion[ref];
            gain = 1.0f + (OCCLUSION_GAIN - 1.0f) * occlusion;
            gainHF *= 1.0f + (OCCLUSION_GAIN_HF - 1.0f) * occlusion;
            if (m_bUnderwater)
            {
                gain *= UNDERWATER_GAIN;
                gainHF *= UNDERWATER_GAIN_HF;
            }
        }
    }
    float inCar = 0.0f;
    if (!pSound->GetFrontEnd() && m_pCar)
    {
        float past = (*pSound->GetpPosition() - m_pCar->GetPosition()).Magnitude() - m_pCar->GetBoundRadius();
        inCar = m_fInCar * CMaths::Clamp(past / IN_CAR_FADE_DISTANCE, 0.0f, 1.0f);
    }
    else if (!pSound->GetFrontEnd() || pSound->GetOutside())
        inCar = m_fInCar;
    gain *= CMaths::Lerp(1.0f, IN_CAR_GAIN, inCar);
    gainHF *= CMaths::Lerp(1.0f, IN_CAR_GAIN_HF, inCar);
    AEAudioHardware.SetChannelLowPass(m_AudioHardwareHandle, nChannel, gain, gainHF);
}

// a job of its own thread's calls doesn't wait for itself
static CJobGroup s_serviceGroup;
static thread_local bool s_bInServiceJob;

void CAESoundManager::WaitForService()
{
    if (!s_bInServiceJob)
        s_serviceGroup.Wait();
}

void CAESoundManager::Service(bool bOnWorker)
{
    ZoneScopedN("CAESoundManager::Service");

    int16 i;
    int16 TimeElapsed;
    uint32 TimeNow;

    for (i = 0; i < m_AllocatedPhysicalChannels; i++)
        m_PrioritisedSoundList[i] = -1;

    // optimisation: the loops stop past the last sound in use, RequestNewSound moves it on for what's requested meanwhile
    m_nSoundsInUseEnd = MAX_VIRTUAL_SOUNDS;
    while (m_nSoundsInUseEnd > 0 && !m_VirtuallyPlayingSoundList[m_nSoundsInUseEnd - 1].GetCurrentlyInUse())
        m_nSoundsInUseEnd--;

    if (CTimer::m_UserPause || CTimer::m_CodePause || m_bManualPause)
    {
        TimeNow = CTimer::GetCurrentTimeInPauseMode();
        if (!m_GamePausedLastFrame)
        {
            m_TimeLastCalledUnpaused = m_TimeLastCalled;
            m_TimeLastCalled = TimeNow;
            TimeElapsed = 0;
        }
        else
        {
            TimeElapsed = TimeNow - m_TimeLastCalled;
            m_TimeLastCalled = TimeNow;
        }
        m_GamePausedLastFrame = TRUE;
    }
    else
    {
        TimeNow = CTimer::GetTimeInMilliseconds();
        if (!m_GamePausedLastFrame)
        {
            TimeElapsed = TimeNow - m_TimeLastCalled;
        }
        else
        {
            TimeElapsed = TimeNow - m_TimeLastCalledUnpaused;
        }
        m_TimeLastCalled = CTimer::GetTimeInMilliseconds();
        m_GamePausedLastFrame = FALSE;
    }

    AEAudioHardware.GetChannelPlayTimes(m_AudioHardwareHandle, m_ChannelPosition);
    AEAudioHardware.GetVirtualChannelSoundLengths(m_VirtualChannelSoundLengths);
    AEAudioHardware.GetVirtualChannelSoundLoopStartTimes(m_VirtualChannelSoundLoopStartTimes);

    for (i = 0; i < m_nSoundsInUseEnd; i++)
    {
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse() && m_VirtuallyPlayingSoundList[i].GetAudioHardwareAware() && m_VirtuallyPlayingSoundList[i].GetStartPercentage())
        {
            m_VirtuallyPlayingSoundList[i].SetIndividualEnvironment(SOUND_START_PERCENTAGE, FALSE);
            if (!m_VirtuallyPlayingSoundList[i].GetPhysicallyPlaying())
            {
                m_VirtuallyPlayingSoundList[i].SetPlayTime(m_VirtuallyPlayingSoundList[i].GetPlayTime() * m_VirtualChannelSoundLengths[i] / 100.0f);
            }
        }
    }

    for (i = 0; i < m_AllocatedPhysicalChannels; i++)
    {
        if (m_PhysicallyPlayingSoundList[i].GetSoundReference() != -1)
        {
            m_VirtuallyPlayingSoundList[m_PhysicallyPlayingSoundList[i].GetSoundReference()].SetPlayTime(m_ChannelPosition[i]);

            if (m_VirtuallyPlayingSoundList[m_PhysicallyPlayingSoundList[i].GetSoundReference()].GetRequestedStopped())
            {
                AEAudioHardware.StopSound(m_AudioHardwareHandle, i);
            }
        }
    }

    for (i = 0; i < m_nSoundsInUseEnd; i++)
    {
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse() && m_VirtuallyPlayingSoundList[i].GetAudioHardwareAware() && m_VirtuallyPlayingSoundList[i].HasStarted())
        {
            if ((CTimer::m_UserPause || CTimer::m_CodePause || m_bManualPause) && !m_VirtuallyPlayingSoundList[i].GetUnpausable())
            {
                m_VirtuallyPlayingSoundList[i].UpdatePlayTime(m_VirtualChannelSoundLengths[i], m_VirtualChannelSoundLoopStartTimes[i], 0);
            }
            else
            {
                m_VirtuallyPlayingSoundList[i].UpdatePlayTime(m_VirtualChannelSoundLengths[i], m_VirtualChannelSoundLoopStartTimes[i], TimeElapsed);
            }
        }
    }

    // after the play times, a sound that starts now starts at its beginning
    for (i = 0; i < m_nSoundsInUseEnd; i++)
    {
        CAESound& sound = m_VirtuallyPlayingSoundList[i];
        if (sound.GetCurrentlyInUse() && sound.GetAudioHardwareAware() && sound.GetDelay() > 0 && (!m_GamePausedLastFrame || sound.GetUnpausable()))
            sound.SetDelay(CMaths::Max(sound.GetDelay() - TimeElapsed, 0));
    }

    for (i = 0; i < m_AllocatedPhysicalChannels; i++)
    {
        if (m_ChannelPosition[i] == -1)
        {
            m_PhysicallyPlayingSoundList[i].SetSoundReference(-1);
        }
    }

    for (i = 0; i < m_nSoundsInUseEnd; i++)
    {
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse() && m_VirtuallyPlayingSoundList[i].HasStarted())
        {
            if (m_VirtuallyPlayingSoundList[i].GetPlayTime() == -1)
            {
                m_VirtuallyPlayingSoundList[i].SoundHasFinished();
            }
        }
    }

    for (i = 0; i < m_nSoundsInUseEnd; i++)
    {
        // a sound on its way to the camera doesn't fade yet
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse() && m_VirtuallyPlayingSoundList[i].GetDelay() == 0)
        {
            m_VirtuallyPlayingSoundList[i].UpdateParameters(m_VirtuallyPlayingSoundList[i].GetPlayTime());
        }
    }

    m_nTimeElapsed = TimeElapsed;
    m_bOcclusion = CExtraSettings::Get(EXTRA_SETTING_OCCLUSION) != 0;
    m_bUnderwater = CWeather::UnderWaterness >= 0.5f;
    m_pCar = FindPlayerVehicle();
    float fInCarStep = CMaths::Max(TimeElapsed, 0) / IN_CAR_FADE_MS;
    if (m_pCar && IsClosedCar(m_pCar))
        m_fInCar = CMaths::Min(m_fInCar + fInCarStep, 1.0f);
    else
        m_fInCar = CMaths::Max(m_fInCar - fInCarStep, 0.0f);

    CAEAudioEnvironment::UpdateMixer();
    // a new device is opened by the thread the first one was
    AEAudioHardware.ServiceMixer();

    CJobManager::RunJobLater(s_serviceGroup, [this] {
        s_bInServiceJob = true;
        ServiceChannels();
        s_bInServiceJob = false;
    });
    if (!bOnWorker)
        FinishService();
}

void CAESoundManager::FinishService()
{
    ZoneScopedN("CAESoundManager::FinishService");

    WaitForService();
    if (m_bOcclusion)
        UpdateOcclusion();
    if (m_nChannelsHeld)
        AEAudioHardware.ServiceChannels(m_nChannelsHeld << m_AudioHardwareHandle);
    AEAudioHardware.ServiceBanks();
}

// the sounds that are loud enough get the channels, and the channels what's heard. It only reads the entities, the camera
// and the player, and has the sounds and the channels for itself
void CAESoundManager::ServiceChannels()
{
    ZoneScopedN("CAESoundManager::ServiceChannels");

    int16 i, j, k, l;
    tSoundReference FirstFreeSlot;
    tSoundReference NextPotentialPhysicalSlot;
    float AlreadyPrioritisedSoundVolume;
    bool AlreadyPrioritisedPlayPhysically;
    float ContenderSoundVolume = 0.0f;
    bool ContenderPlayPhysically;
    CAESound* pSoundPlaying;
    CAESound* pTempSound;
    CVector RelativePosition(1.0f, 0.0f, 0.0f);
    int8 nFrameDelay;

    for (i = 0; i < m_nSoundsInUseEnd; i++)
    {
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse())
        {
            m_VirtuallyPlayingSoundList[i].CalculateVolume();
        }
    }

    FirstFreeSlot = 0;
    for (i = 0; i < m_AllocatedPhysicalChannels; i++)
    {
        if (m_PhysicallyPlayingSoundList[i].GetSoundReference() != -1)
        {
            if (m_VirtuallyPlayingSoundList[m_PhysicallyPlayingSoundList[i].GetSoundReference()].GetUncancellable())
            {
                m_PrioritisedSoundList[FirstFreeSlot++] = m_PhysicallyPlayingSoundList[i].GetSoundReference();
            }
        }
    }

    for (i = 0; i < m_nSoundsInUseEnd; i++)
    {
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse() && !(m_VirtuallyPlayingSoundList[i].GetPhysicallyPlaying() && m_VirtuallyPlayingSoundList[i].GetUncancellable()) &&
            m_VirtuallyPlayingSoundList[i].HasStarted())
        {
            ContenderSoundVolume = m_VirtuallyPlayingSoundList[i].GetListenerVolume();
            ContenderPlayPhysically = m_VirtuallyPlayingSoundList[i].GetPlayPhysically();

            for (j = m_AllocatedPhysicalChannels - 1; j >= FirstFreeSlot; j--)
            {
                if (m_PrioritisedSoundList[j] != -1)
                    break;
            }

            for (k = j; k >= FirstFreeSlot; k--)
            {
                AlreadyPrioritisedSoundVolume = m_VirtuallyPlayingSoundList[m_PrioritisedSoundList[k]].GetListenerVolume();
                AlreadyPrioritisedPlayPhysically = m_VirtuallyPlayingSoundList[m_PrioritisedSoundList[k]].GetPlayPhysically();

                if (ContenderSoundVolume < AlreadyPrioritisedSoundVolume && ContenderPlayPhysically <= AlreadyPrioritisedPlayPhysically)
                {
                    break;
                }
            }

            if (k != m_AllocatedPhysicalChannels - 1)
            {
                for (l = m_AllocatedPhysicalChannels - 1; l > k + 1; l--)
                {
                    m_PrioritisedSoundList[l] = m_PrioritisedSoundList[l - 1];
                }
                m_PrioritisedSoundList[k + 1] = i;
            }
        }
    }

    for (i = 0; i < m_AllocatedPhysicalChannels; i++)
    {
        if (m_PhysicallyPlayingSoundList[i].m_SoundReference != -1)
        {
            for (j = 0; j < m_AllocatedPhysicalChannels; j++)
            {
                if (m_PhysicallyPlayingSoundList[i].GetSoundReference() == m_PrioritisedSoundList[j])
                    break;
            }

            if (j != m_AllocatedPhysicalChannels)
            {
                m_PrioritisedSoundList[j] = -1;
            }
            else
            {
                m_VirtuallyPlayingSoundList[m_PhysicallyPlayingSoundList[i].GetSoundReference()].SetPhysicallyPlaying(FALSE);
                m_PhysicallyPlayingSoundList[i].SetSoundReference(-1);
                AEAudioHardware.StopSound(m_AudioHardwareHandle, i);
            }
        }
    }

    NextPotentialPhysicalSlot = 0;
    for (i = 0; i < m_AllocatedPhysicalChannels; i++)
    {
        if (m_PrioritisedSoundList[i] != -1)
        {
            for (; NextPotentialPhysicalSlot < m_AllocatedPhysicalChannels; NextPotentialPhysicalSlot++)
            {
                if (m_PhysicallyPlayingSoundList[NextPotentialPhysicalSlot].m_SoundReference == -1)
                {
                    m_PhysicallyPlayingSoundList[NextPotentialPhysicalSlot].SetSoundReference(m_PrioritisedSoundList[i]);
                    m_VirtuallyPlayingSoundList[m_PrioritisedSoundList[i]].SetPhysicallyPlaying(TRUE);
                    pSoundPlaying = &m_VirtuallyPlayingSoundList[m_PrioritisedSoundList[i]];

                    float freq = pSoundPlaying->GetRelativePlaybackFrequencyWithDoppler() * pSoundPlaying->GetSlowMoFrequencyScalingFactor();

                    AEAudioHardware.PlaySound(m_AudioHardwareHandle, NextPotentialPhysicalSlot, pSoundPlaying->GetSoundID(), pSoundPlaying->m_BankSlotID,
                                              pSoundPlaying->m_nPlayTime,
                                              (int32)pSoundPlaying->GetFrontEnd() | (pSoundPlaying->GetStartPercentage() * AE_CHANNEL_START_PERCENTAGE) |
                                                  (pSoundPlaying->GetMusicMastered() * AE_CHANNEL_MUSIC_MASTERED) | (pSoundPlaying->GetUnduckable() * AE_CHANNEL_UNDUCKABLE) |
                                                  (pSoundPlaying->GetUncompressable() * AE_CHANNEL_UNCOMPRESSABLE) | (pSoundPlaying->GetRolledOff() * AE_CHANNEL_ROLLED_OFF) |
                                                  (pSoundPlaying->GetSmoothDucking() * AE_CHANNEL_SMOOTH_DUCKING) | (pSoundPlaying->GetForcedFront() * AE_CHANNEL_FORCED_FRONT) |
                                                  ((pSoundPlaying->GetFrontEnd() && pSoundPlaying->GetUnpausable()) * AE_CHANNEL_FRONT_END_UNPAUSABLE),
                                              pSoundPlaying->GetRelativeFrequency());

                    AEAudioHardware.SetChannelVolume(m_AudioHardwareHandle, NextPotentialPhysicalSlot, pSoundPlaying->GetListenerVolume(), FALSE);

                    pSoundPlaying->GetRelativePosition(&RelativePosition);
                    AEAudioHardware.SetChannelPosition(m_AudioHardwareHandle, NextPotentialPhysicalSlot, &RelativePosition, FALSE);

                    AEAudioHardware.SetChannelFrequencyScalingFactor(m_AudioHardwareHandle, NextPotentialPhysicalSlot, freq);
                    NextPotentialPhysicalSlot++;
                    break;
                }
            }
        }
    }

    // a new one behind a wall starts muffled, once there's a ray to tell
    m_nChannelsHeld = 0;
    if (m_bOcclusion)
    {
        EaseOcclusion();
        for (i = 0; i < m_AllocatedPhysicalChannels; i++)
        {
            tSoundReference ref = m_PhysicallyPlayingSoundList[i].GetSoundReference();
            if (ref == -1 || m_afOcclusionTarget[ref] >= 0.0f)
                continue;
            m_afOcclusion[ref] = 0.0f;
            if (m_VirtuallyPlayingSoundList[ref].GetFrontEnd())
                m_afOcclusionTarget[ref] = 0.0f;
            else
                m_nChannelsHeld |= 1ull << i;
        }
    }

    for (i = 0; i < m_AllocatedPhysicalChannels; i++)
    {
        if (m_PhysicallyPlayingSoundList[i].m_SoundReference != -1)
        {
            if (m_VirtuallyPlayingSoundList[m_PhysicallyPlayingSoundList[i].GetSoundReference()].GetCurrentlyInUse())
            {
                pTempSound = &m_VirtuallyPlayingSoundList[m_PhysicallyPlayingSoundList[i].GetSoundReference()];
                if (CTimer::m_UserPause || CTimer::m_CodePause || m_bManualPause)
                {
                    if (pTempSound->GetUnpausable())
                    {
                        AEAudioHardware.SetChannelVolume(m_AudioHardwareHandle, i, pTempSound->GetListenerVolume(), FALSE);
                        AEAudioHardware.SetChannelFrequencyScalingFactor(m_AudioHardwareHandle, i,
                                                                         (pTempSound->GetRelativePlaybackFrequencyWithDoppler() * pTempSound->GetSlowMoFrequencyScalingFactor()));
                    }
                    else
                    {
                        AEAudioHardware.SetChannelVolume(m_AudioHardwareHandle, i, AE_VOLUME_SILENT, FALSE);
                        AEAudioHardware.SetChannelFrequencyScalingFactor(m_AudioHardwareHandle, i, 0.0f);
                    }
                }
                else
                {
                    AEAudioHardware.SetChannelVolume(m_AudioHardwareHandle, i, pTempSound->GetListenerVolume(), FALSE);
                    // see the unpausable arm
                    AEAudioHardware.SetChannelFrequencyScalingFactor(m_AudioHardwareHandle, i,
                                                                     (pTempSound->GetRelativePlaybackFrequencyWithDoppler() * pTempSound->GetSlowMoFrequencyScalingFactor()));
                }

                pTempSound->GetRelativePosition(&RelativePosition);
                AEAudioHardware.SetChannelPosition(m_AudioHardwareHandle, i, &RelativePosition, FALSE);

                SetChannelLowPass(i);
                CEntity* pEntity = pTempSound->GetpPhysicalEntity();
                AEAudioHardware.SetChannelRadius(m_AudioHardwareHandle, i, pEntity && !pTempSound->GetFrontEnd() ? CMaths::Min(pEntity->GetBoundRadius(), SOUND_MAX_RADIUS) : 0.0f);
            }
        }
    }

    AEAudioHardware.RescaleChannelVolumes();
    AEAudioHardware.ServiceChannels(~(m_nChannelsHeld << m_AudioHardwareHandle));

    for (i = 0; i < m_nSoundsInUseEnd; i++)
    {
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse())
        {
            m_VirtuallyPlayingSoundList[i].SetAudioHardwareAware(TRUE);
            nFrameDelay = m_VirtuallyPlayingSoundList[i].GetFrameDelay();

            if (nFrameDelay > 0)
            {
                if (!(CTimer::m_UserPause || CTimer::m_CodePause || m_bManualPause) || m_VirtuallyPlayingSoundList[i].GetUnpausable())
                {
                    m_VirtuallyPlayingSoundList[i].SetFrameDelay(nFrameDelay - 1);
                }
            }
        }
    }
}

CAESound* CAESoundManager::RequestNewSound(CAESound* pRequestedSound, int32 nDelay)
{
    WaitForService();
    ZoneScopedN("CAESoundManager::RequestNewSound");

    int16 i;

    for (i = 0; i < MAX_VIRTUAL_SOUNDS; i++)
    {
        if (!m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse())
        {
            m_VirtuallyPlayingSoundList[i] = *pRequestedSound;
            pRequestedSound->UnregisterWithPhysicalEntity();
            m_VirtuallyPlayingSoundList[i].NewVPSLentry();
            m_VirtuallyPlayingSoundList[i].SetDelay(nDelay);
            if (i >= m_nSoundsInUseEnd)
                m_nSoundsInUseEnd = i + 1;
            m_afOcclusion[i] = m_afOcclusionTarget[i] = -1.0f;

            AEAudioHardware.RequestVirtualChannelSoundInfo(i, m_VirtuallyPlayingSoundList[i].GetSoundID(), m_VirtuallyPlayingSoundList[i].GetBankSlotID());

            break;
        }
    }

    if (i < MAX_VIRTUAL_SOUNDS)
        return &m_VirtuallyPlayingSoundList[i];

    return NULL;
}

int16 CAESoundManager::AreSoundsPlayingInBankSlot(int16 BankSlotID)
{
    WaitForService();
    int16 i;
    bool VirtuallyPlaying = FALSE;

    for (i = 0; i < MAX_VIRTUAL_SOUNDS; i++)
    {
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse())
        {
            if (m_VirtuallyPlayingSoundList[i].GetBankSlotID() == BankSlotID)
            {
                if (m_VirtuallyPlayingSoundList[i].GetPhysicallyPlaying())
                    return AE_SOUND_PHYSICALLY_PLAYING;
                VirtuallyPlaying = TRUE;
            }
        }
    }

    if (VirtuallyPlaying)
        return AE_SOUND_VIRTUALLY_PLAYING;

    return AE_SOUND_NOT_PLAYING;
}

int16 CAESoundManager::AreSoundsOfThisEventPlayingForThisEntity(int16 nAudioEvent, CAEAudioEntity* pAudioEntity)
{
    WaitForService();
    int16 i;
    bool VirtuallyPlaying = FALSE;

    for (i = 0; i < MAX_VIRTUAL_SOUNDS; i++)
    {
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse())
        {
            if (m_VirtuallyPlayingSoundList[i].GetAudioEvent() == nAudioEvent && m_VirtuallyPlayingSoundList[i].GetpAudioEntity() == pAudioEntity)
            {
                if (m_VirtuallyPlayingSoundList[i].GetPhysicallyPlaying())
                    return AE_SOUND_PHYSICALLY_PLAYING;
                VirtuallyPlaying = TRUE;
            }
        }
    }

    if (VirtuallyPlaying)
        return AE_SOUND_VIRTUALLY_PLAYING;

    return AE_SOUND_NOT_PLAYING;
}

int16 CAESoundManager::AreSoundsOfThisEventPlayingForThisEntityAndPhysical(int16 nAudioEvent, CAEAudioEntity* pAudioEntity, CPhysical* pPhysical)
{
    WaitForService();
    int16 i;
    bool VirtuallyPlaying = FALSE;

    for (i = 0; i < MAX_VIRTUAL_SOUNDS; i++)
    {
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse())
        {
            if (m_VirtuallyPlayingSoundList[i].GetAudioEvent() == nAudioEvent && m_VirtuallyPlayingSoundList[i].GetpAudioEntity() == pAudioEntity &&
                m_VirtuallyPlayingSoundList[i].GetpPhysicalEntity() == (CEntity*)pPhysical)
            {
                if (m_VirtuallyPlayingSoundList[i].GetPhysicallyPlaying())
                    return AE_SOUND_PHYSICALLY_PLAYING;
                VirtuallyPlaying = TRUE;
            }
        }
    }

    if (VirtuallyPlaying)
        return AE_SOUND_VIRTUALLY_PLAYING;

    return AE_SOUND_NOT_PLAYING;
}

void CAESoundManager::CancelSoundsOfThisEventPlayingForThisEntity(int16 nAudioEvent, CAEAudioEntity* pAudioEntity)
{
    WaitForService();
    int16 i;

    for (i = 0; i < MAX_VIRTUAL_SOUNDS; i++)
    {
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse())
        {
            if (m_VirtuallyPlayingSoundList[i].GetAudioEvent() == nAudioEvent && m_VirtuallyPlayingSoundList[i].GetpAudioEntity() == pAudioEntity)
            {
                m_VirtuallyPlayingSoundList[i].StopSoundAndForget();
            }
        }
    }
}

void CAESoundManager::CancelSoundsOfThisEventPlayingForThisEntityAndPhysical(int16 nAudioEvent, CAEAudioEntity* pAudioEntity, CPhysical* pPhysical)
{
    WaitForService();
    int16 i;

    for (i = 0; i < MAX_VIRTUAL_SOUNDS; i++)
    {
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse())
        {
            if (m_VirtuallyPlayingSoundList[i].GetAudioEvent() == nAudioEvent && m_VirtuallyPlayingSoundList[i].GetpAudioEntity() == pAudioEntity &&
                m_VirtuallyPlayingSoundList[i].GetpPhysicalEntity() == (CEntity*)pPhysical)
            {
                m_VirtuallyPlayingSoundList[i].StopSoundAndForget();
            }
        }
    }
}

void CAESoundManager::CancelSoundsInBankSlot(int16 BankSlotID, bool Forget)
{
    WaitForService();
    int16 i;

    for (i = 0; i < MAX_VIRTUAL_SOUNDS; i++)
    {
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse())
        {
            if (m_VirtuallyPlayingSoundList[i].GetBankSlotID() == BankSlotID)
            {
                if (Forget)
                    m_VirtuallyPlayingSoundList[i].StopSoundAndForget();
                else
                    m_VirtuallyPlayingSoundList[i].StopSound();
            }
        }
    }
}

void CAESoundManager::CancelSoundsOwnedByAudioEntity(CAEAudioEntity* pAudioEntity, bool Forget)
{
    WaitForService();
    int16 i;

    for (i = 0; i < MAX_VIRTUAL_SOUNDS; i++)
    {
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse())
        {
            if (m_VirtuallyPlayingSoundList[i].GetpAudioEntity() == pAudioEntity)
            {
                if (Forget)
                    m_VirtuallyPlayingSoundList[i].StopSoundAndForget();
                else
                    m_VirtuallyPlayingSoundList[i].StopSound();
            }
        }
    }
}

void CAESoundManager::GetDebugStats(int32* pNumSounds, int32* pNumPlaying, int32* pNumChannels)
{
    *pNumSounds = 0;
    *pNumPlaying = 0;
    for (int i = 0; i < MAX_VIRTUAL_SOUNDS; i++)
    {
        const CAESound& sound = m_VirtuallyPlayingSoundList[i];
        if (!sound.m_bCurrentlyInUse)
            continue;
        (*pNumSounds)++;
        if (sound.m_bPhysicallyPlaying)
            (*pNumPlaying)++;
    }
    *pNumChannels = m_AllocatedPhysicalChannels;
}
