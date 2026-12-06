// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"

#include <thread>

// Android's OALSource. The original's calls go through IDirectSoundBuffer's vtable slots (GetStatus, GetVolume,
// SetVolume, Stop, AddRef, Release), these through the mixer's buffer's (AEAudioMixer.h), with its volumes in
// hundredths of a decibel
class CAESoundBuffer;

// real name unknown: named from its use in CAESmoothFadeThread (m_fadeRequests' size and the loops over it; was 64)
#define MAX_SMOOTH_FADE_REQUESTS 64

enum AE_FADE_STATE
{
    AE_FADE_STATE_IDLE,
    AE_FADE_STATE_ACTIVE,
    AE_FADE_STATE_CANCELLED,
};

typedef struct
{
    CAESoundBuffer* oalSource;
    float startVol;
    float finishVol;
    float volDiff;
    float currentVol;
    bool shouldStop;
    uint16 duration;
    AE_FADE_STATE state;
    uint32 timeRequested;
} FadeRequest;

class CAESmoothFadeThread
{
    // deviation: a std::thread in place of the original's CreateThread handle and thread id
    std::thread m_Thread;
    FadeRequest m_fadeRequests[MAX_SMOOTH_FADE_REQUESTS];
    bool m_bInitialised;
    bool m_bActive;
    uint16 m_numRequests;
    uint16 m_lastRequest;
    uint16 m_oldestRequest;
    uint32 m_currentTime;
    bool m_bSmoothFadesDisabled;
    int m_nSmoothFades;

public:
    CAESmoothFadeThread();
    ~CAESmoothFadeThread();
    bool Initialise();
    void WaitForExit();
    void Start();
    void Stop();
    bool RequestFade(CAESoundBuffer* oalSource, float finishVolume, int16 duration, bool shouldStop);
    void CancelFade(CAESoundBuffer* oalSource);
    void SetBufferVolume(CAESoundBuffer* oalSource, float volume);
    void Enable();
    void Disable();
    void SetSmoothFadeLimit(int nSmoothFades)
    {
        m_nSmoothFades = nSmoothFades;
    }
    uint64 GetTimeInMilliseconds();

private:
    void InitialiseRequestSlots();
    static void SmoothFadeProc(CAESmoothFadeThread* _this);
    void Service();
};

extern CAESmoothFadeThread AESmoothFadeThread;
