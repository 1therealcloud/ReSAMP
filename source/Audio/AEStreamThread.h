#pragma once

#include "../Core/dma.h"

#include <mutex>
#include <thread>

class CAETrackLoader;
class CAEStreamingChannel;

// deviation: std::thread and std::mutex in place of the original's CreateThread handle and critical section
class CAEStreamThread
{
    std::thread m_thread;
    CAEStreamingChannel* m_pStreamingChannel;
    CAETrackLoader* m_pTrackLoader;
    bool m_bInitialised;
    bool m_bActive;
    bool m_bNeedService;
    bool m_bUserTrack;
    bool m_bUserNextTrack;
    bool m_bInvalidTrack;
    bool m_bShouldStop;
    unsigned int m_trackID;
    unsigned int m_startOffsetMs;
    int m_nextTrackID;
    char m_trackFlags;
    int m_trackLengthMs;
    int m_activeTrackID;
    int m_playingTrackID;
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
