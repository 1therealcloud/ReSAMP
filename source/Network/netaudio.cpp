#include "netaudio.h"

#include "../Audio/AEAmbienceTrackManager.h"
#include "../Audio/AudioEngine.h"

// script mission audio slot 1
static const UInt8 SOUND_SLOT = 0;

enum
{
    SOUND_NONE,
    SOUND_LOADING,
    SOUND_PLAYING,
};
static int s_iSoundState = SOUND_NONE;

void NetPlaySound(int iSound, const CVector& vecPos)
{
    CVector vecSound = vecPos;
    if (iSound == 0)
    {
        // opcode 040d
        if (s_iSoundState != SOUND_NONE)
        {
            AudioEngine.ClearMissionAudio(SOUND_SLOT);
            s_iSoundState = SOUND_NONE;
        }
        AEAmbienceTrackManager.StopSpecialMissionAmbienceTrack();
    }
    else if (iSound == 1)
    {
        // sa-mp only sets a flag nothing reads
    }
    else if (iSound < 1000)
        AEAmbienceTrackManager.PlaySpecialMissionAmbienceTrack(iSound);
    else if (iSound < 2000)
        AudioEngine.ReportMissionAudioEvent((UInt16)iSound, vecSound); // opcode 018c
    else
    {
        // opcodes 040d, 03cf, 03d7
        AudioEngine.ClearMissionAudio(SOUND_SLOT);
        AudioEngine.PreloadMissionAudio(SOUND_SLOT, (tAudioEvent)iSound);
        AudioEngine.SetMissionAudioPosition(SOUND_SLOT, vecSound);
        s_iSoundState = SOUND_LOADING;
    }
}

void NetProcessSound()
{
    // opcodes 03d0, 03d1
    if (s_iSoundState == SOUND_LOADING && AudioEngine.GetMissionAudioLoadingStatus(SOUND_SLOT) == 1)
    {
        AudioEngine.PlayLoadedMissionAudio(SOUND_SLOT);
        s_iSoundState = SOUND_PLAYING;
    }
}
