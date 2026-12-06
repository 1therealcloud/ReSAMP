// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"

#include <mutex>
#include <thread>

class CAETrackLoader;
class CAEStreamingChannel;

// Android's members, with a thread and a mutex for its OS wrapper's thread, mutexes and semaphore
// deviation: std::thread and std::mutex in place of the original's CreateThread handle, thread id and critical section,
// so the layout differs
class CAEStreamThread
{
    std::thread m_thread;
    CAEStreamingChannel* m_pStreamingChannel; // 0x8
    CAETrackLoader* m_pTrackLoader;           // 0xc
    bool m_bInitialised;                      // 0x10
    bool m_bActive;                           // 0x11
    bool m_bNeedService;                      // 0x12
    bool m_bUserTrack;                        // 0x13
    bool m_bUserNextTrack;                    // 0x14
    bool m_bInvalidTrack;                     // 0x15
    bool m_bShouldStop;                       // 0x16
    unsigned int m_trackID;                   // 0x18
    unsigned int m_startOffsetMs;             // 0x1c
    int m_nextTrackID;                        // 0x20
    char m_trackFlags;                        // 0x24
    int m_playTime;                           // 0x28
    int m_trackLengthMs;                      // 0x2c
    int m_activeTrackID;                      // 0x30
    int m_playingTrackID;                     // 0x34
    std::mutex m_mutex;
    bool m_bPaused = false;
public:
    CAEStreamThread();
    ~CAEStreamThread();
    bool Initialise(CAEStreamingChannel* pStreamingChannel);
    void Start();
    void Resume();
    void Pause();
    void Stop();
    void WaitForExit();
    void PlayTrack(unsigned int TrackID, int NextTrackID, unsigned int StartOffsetMs, char TrackFlags, bool bUserTrack, bool bUserNextTrack);
    void StopTrack();
    long int GetTrackPlayTime();
    int GetTrackLengthMs();
    int GetActiveTrackID();
    int GetPlayingTrackID();
    bool IsUserTrack();

private:
    void Service();
    static void MainLoop(void* pData);
};
