#include "AESoundManager.h"

#include "../Core/Camera.h"
#include "../Core/Entity.h"
#include "../Core/ExtraSettings.h"
#include "../Core/Timer.h"
#include "../Core/World.h"
#include "../Maths/Maths.h"
#include "../Renderer/weather.h"
#include "AEAudioEntity.h"
#include "AEAudioEnvironment.h"
#include "AEAudioHardware.h"
#include "AEAudioUtility.h"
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
    UnregisterWithPhysicalEntity();
}

void CAESound::StopSoundAndForget()
{
    SetRequestedStopped(TRUE);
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

void CAESoundManager::Terminate()
{
    delete[] m_PhysicallyPlayingSoundList;
    delete[] m_ChannelPosition;
    delete[] m_PrioritisedSoundList;

    m_PhysicallyPlayingSoundList = NULL;
    m_ChannelPosition = NULL;
    m_PrioritisedSoundList = NULL;
}

void CAESoundManager::Reset()
{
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
    m_bManualPause = On;
}

// optimisation: a channel's rays every few ms (two a frame at 60 fps) whatever the frame rate, a new sound's at once
static const int32 OCCLUSION_RAY_MS = 8;
static const int32 OCCLUSION_RAYS_MAX = 4;
static const float OCCLUSION_FADE_MS = 200.0f;
// closer there's nothing between, and the ray stops short of the sound, often on a wall or in a door
static const float OCCLUSION_MIN_DISTANCE = 2.0f;
static const float OCCLUSION_END_SHORT = 1.0f;
// a blocked sound's tried again around the wall, over it and to the sides at both ends, half muffled if one gets by
static const float OCCLUSION_DETOUR = 3.0f;
static const float OCCLUSION_DIFFRACTED = 0.5f;
// behind a wall, -6 db and the highs cut, and under water, everything but the frontend's
static const float OCCLUSION_GAIN = 0.5f;
static const float OCCLUSION_GAIN_HF = 0.15f;
static const float UNDERWATER_GAIN = 0.7f;
static const float UNDERWATER_GAIN_HF = 0.05f;
// the air takes the highs of far sounds, a share a metre
static const float AIR_ABSORPTION_GAIN_HF = 0.99f;
// near, the direct sound's over the reverb, far the reverb's more of it
static const float REVERB_SEND_NEAR = 0.3f;
static const float REVERB_SEND_NEAR_DISTANCE = 5.0f;
static const float REVERB_SEND_FAR_DISTANCE = 60.0f;
static const float DIRECT_FAR_GAIN = 0.7f;
static const float DIRECT_FAR_START = 30.0f;
static const float DIRECT_FAR_END = 120.0f;
// a far gunshot's or explosion's (louder than that) lows go too, it's a thin crack
static const float LOUD_SOUND_VOLUME = 6.0f;
static const float FAR_LOUD_GAIN_LF = 0.4f;
static const float FAR_LOUD_START = 60.0f;
static const float FAR_LOUD_END = 150.0f;

// 0 at start, 1 at end
static float DistanceFactor(float distance, float start, float end)
{
    return CMaths::Clamp((distance - start) / (end - start), 0.0f, 1.0f);
}
// a far sound's heard late, as the light's quicker
static const float SPEED_OF_SOUND = 343.0f;
static const float SOUND_DELAY_MAX_DISTANCE = 350.0f;
// a car's, a ped's or a heli's sound as big as it, a big object's no bigger than this
static const float SOUND_MAX_RADIUS = 8.0f;

static bool IsPathClear(const CVector& from, const CVector& to)
{
    return CWorld::GetIsLineOfSightClear(from, to, true, false, false, true, false, true, false);
}

// buildings and objects but the sound's own, glass and fences let it through
float CAESoundManager::GetOcclusion(const CVector& position, CEntity* pIgnoreEntity)
{
    CVector camPos = TheCamera.GetPosition();
    CVector toSound = position - camPos;
    float distance = toSound.Magnitude();
    if (distance < OCCLUSION_MIN_DISTANCE)
        return 0.0f;
    CVector soundPos = camPos + toSound * ((distance - OCCLUSION_END_SHORT) / distance);
    CWorld::pIgnoreEntity = pIgnoreEntity;
    float occlusion = 1.0f;
    if (IsPathClear(camPos, soundPos))
        occlusion = 0.0f;
    else
    {
        CVector up(0.0f, 0.0f, OCCLUSION_DETOUR);
        CVector side = CrossProduct(toSound, CVector(0.0f, 0.0f, 1.0f));
        if (side.NormaliseAndMag() == 0.0f)
            side = CVector(OCCLUSION_DETOUR, 0.0f, 0.0f);
        else
            side *= OCCLUSION_DETOUR;
        CVector detours[] = {soundPos + up, soundPos + side, soundPos - side, camPos + up, camPos + side, camPos - side};
        for (const CVector& detour : detours)
        {
            if (IsPathClear(camPos, detour) && IsPathClear(detour, soundPos))
            {
                occlusion = OCCLUSION_DIFFRACTED;
                break;
            }
        }
    }
    CWorld::pIgnoreEntity = NULL;
    return occlusion;
}

void CAESoundManager::GetFilter(float distance, bool bLoud, float occlusion, float* pGain, float* pGainLF, float* pGainHF, float* pSendGain)
{
    float gain = 1.0f, gainLF = 1.0f;
    float gainHF = powf(AIR_ABSORPTION_GAIN_HF, distance);
    *pSendGain = REVERB_SEND_NEAR + (1.0f - REVERB_SEND_NEAR) * DistanceFactor(distance, REVERB_SEND_NEAR_DISTANCE, REVERB_SEND_FAR_DISTANCE);
    if (CExtraSettings::Get(EXTRA_SETTING_REVERB))
        gain = 1.0f + (DIRECT_FAR_GAIN - 1.0f) * DistanceFactor(distance, DIRECT_FAR_START, DIRECT_FAR_END);
    if (bLoud)
        gainLF = 1.0f + (FAR_LOUD_GAIN_LF - 1.0f) * DistanceFactor(distance, FAR_LOUD_START, FAR_LOUD_END);
    if (CExtraSettings::Get(EXTRA_SETTING_OCCLUSION))
    {
        gain *= 1.0f + (OCCLUSION_GAIN - 1.0f) * occlusion;
        gainHF *= 1.0f + (OCCLUSION_GAIN_HF - 1.0f) * occlusion;
        if (CWeather::UnderWaterness >= 0.5f)
        {
            gain *= UNDERWATER_GAIN;
            gainHF *= UNDERWATER_GAIN_HF;
        }
    }
    *pGain = gain;
    *pGainLF = gainLF;
    *pGainHF = gainHF;
}

void CAESoundManager::UpdateOcclusion(int16 TimeElapsed)
{
    ZoneScopedN("UpdateOcclusion");

    if (!m_AllocatedPhysicalChannels)
        return;
    for (int32 i = 0; i < m_AllocatedPhysicalChannels; i++)
    {
        tSoundReference ref = m_PhysicallyPlayingSoundList[i].GetSoundReference();
        if (ref != -1 && m_afOcclusionTarget[ref] < 0.0f)
            m_afOcclusion[ref] = m_afOcclusionTarget[ref] = m_VirtuallyPlayingSoundList[ref].GetFrontEnd() ? 0.0f : GetOcclusion(*m_VirtuallyPlayingSoundList[ref].GetpPosition(), m_VirtuallyPlayingSoundList[ref].GetpPhysicalEntity());
    }
    if (TimeElapsed > 0)
        m_nOcclusionRayTime += TimeElapsed;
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
            m_afOcclusionTarget[ref] = GetOcclusion(*m_VirtuallyPlayingSoundList[ref].GetpPosition(), m_VirtuallyPlayingSoundList[ref].GetpPhysicalEntity());
    }
    float step = TimeElapsed / OCCLUSION_FADE_MS;
    for (int32 i = 0; i < m_AllocatedPhysicalChannels; i++)
    {
        tSoundReference ref = m_PhysicallyPlayingSoundList[i].GetSoundReference();
        if (ref == -1)
            continue;
        float& occlusion = m_afOcclusion[ref];
        float target = m_afOcclusionTarget[ref];
        occlusion = occlusion < target ? CMaths::Min(occlusion + step, target) : CMaths::Max(occlusion - step, target);
    }
}

void CAESoundManager::Service()
{
    ZoneScopedN("CAESoundManager::Service");

    int16 i, j, k, l;

    tSoundReference FirstFreeSlot;
    tSoundReference NextPotentialPhysicalSlot;
    float AlreadyPrioritisedSoundVolume;
    bool AlreadyPrioritisedPlayPhysically;
    float ContenderSoundVolume = 0.0f;
    bool ContenderPlayPhysically;
    CAESound* pSoundPlaying;
    CAESound* pTempSound;
    int16 TimeElapsed;
    uint32 TimeNow;
    CVector RelativePosition(1.0f, 0.0f, 0.0f);
    int8 nFrameDelay;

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

    // a loop's not delayed, the one it replaces stops at once and there'd be a gap
    for (i = 0; i < m_nSoundsInUseEnd; i++)
    {
        if (m_anStartDelay[i] > 0 && m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse() && m_VirtuallyPlayingSoundList[i].GetAudioHardwareAware() &&
            m_VirtualChannelSoundLoopStartTimes[i] != -1)
            m_anStartDelay[i] = 0;
    }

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
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse() && m_VirtuallyPlayingSoundList[i].GetAudioHardwareAware() && m_VirtuallyPlayingSoundList[i].GetFrameDelay() == 0 &&
            m_anStartDelay[i] <= 0)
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

    for (i = 0; i < m_AllocatedPhysicalChannels; i++)
    {
        if (m_ChannelPosition[i] == -1)
        {
            m_PhysicallyPlayingSoundList[i].SetSoundReference(-1);
        }
    }

    for (i = 0; i < m_nSoundsInUseEnd; i++)
    {
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse() && m_VirtuallyPlayingSoundList[i].GetFrameDelay() == 0 && m_anStartDelay[i] <= 0)
        {
            if (m_VirtuallyPlayingSoundList[i].GetPlayTime() == -1)
            {
                m_VirtuallyPlayingSoundList[i].SoundHasFinished();
            }
        }
    }

    for (i = 0; i < m_nSoundsInUseEnd; i++)
    {
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse())
        {
            m_VirtuallyPlayingSoundList[i].UpdateParameters(m_VirtuallyPlayingSoundList[i].GetPlayTime());
        }
    }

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
            m_VirtuallyPlayingSoundList[i].GetFrameDelay() == 0 && m_anStartDelay[i] <= 0)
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

    bool bOcclusion = CExtraSettings::Get(EXTRA_SETTING_OCCLUSION) != 0;
    if (bOcclusion)
        UpdateOcclusion(TimeElapsed);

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

                float gain = 1.0f, gainLF = 1.0f, gainHF = 1.0f, sendGain = 1.0f;
                if (!pTempSound->GetFrontEnd())
                    GetFilter((*pTempSound->GetpPosition() - TheCamera.GetPosition()).Magnitude(), pTempSound->GetEmittedVolume() > LOUD_SOUND_VOLUME,
                              bOcclusion ? m_afOcclusion[m_PhysicallyPlayingSoundList[i].GetSoundReference()] : 0.0f, &gain, &gainLF, &gainHF, &sendGain);
                AEAudioHardware.SetChannelFilter(m_AudioHardwareHandle, i, gain, gainLF, gainHF, sendGain);
                CEntity* pEntity = pTempSound->GetpPhysicalEntity();
                AEAudioHardware.SetChannelRadius(m_AudioHardwareHandle, i, pEntity && !pTempSound->GetFrontEnd() ? CMaths::Min(pEntity->GetBoundRadius(), SOUND_MAX_RADIUS) : 0.0f);
            }
        }
    }

    AEAudioHardware.Service();

    for (i = 0; i < m_nSoundsInUseEnd; i++)
    {
        if (m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse())
        {
            m_VirtuallyPlayingSoundList[i].SetAudioHardwareAware(TRUE);
            nFrameDelay = m_VirtuallyPlayingSoundList[i].GetFrameDelay();

            if (m_anStartDelay[i] > 0 && (!(CTimer::m_UserPause || CTimer::m_CodePause || m_bManualPause) || m_VirtuallyPlayingSoundList[i].GetUnpausable()))
                m_anStartDelay[i] -= TimeElapsed;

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

CAESound* CAESoundManager::RequestNewSound(CAESound* pRequestedSound)
{
    ZoneScopedN("CAESoundManager::RequestNewSound");

    int16 i;

    for (i = 0; i < MAX_VIRTUAL_SOUNDS; i++)
    {
        if (!m_VirtuallyPlayingSoundList[i].GetCurrentlyInUse())
        {
            m_VirtuallyPlayingSoundList[i] = *pRequestedSound;
            pRequestedSound->UnregisterWithPhysicalEntity();
            m_VirtuallyPlayingSoundList[i].NewVPSLentry();
            if (i >= m_nSoundsInUseEnd)
                m_nSoundsInUseEnd = i + 1;
            m_afOcclusion[i] = m_afOcclusionTarget[i] = -1.0f;
            m_anStartDelay[i] = 0;
            if (!m_VirtuallyPlayingSoundList[i].GetFrontEnd())
            {
                float distance = (*m_VirtuallyPlayingSoundList[i].GetpPosition() - TheCamera.GetPosition()).Magnitude();
                m_anStartDelay[i] = (int16)(CMaths::Min(distance, SOUND_DELAY_MAX_DISTANCE) * 1000.0f / SPEED_OF_SOUND);
            }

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
