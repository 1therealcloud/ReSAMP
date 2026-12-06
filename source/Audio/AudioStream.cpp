#include "AudioStream.h"

#include "../FrontEnd/Frontend.h"
#include "../GUI/clientconfig.h"
#include "../GUI/gui.h"
#include "../Peds/PlayerPed.h"
#include "../Peds/PlayerSlots.h"
#include "../skeleton/skeleton.h"
#include "../win/win.h"
#include "AudioEngine.h"
#include "RadioStations.h"

#pragma warning(push)
#pragma warning(disable : 4200)
#include <bass/bass.h>
#pragma warning(pop)

#include <process.h>
#include <string.h>

static bool s_bInitialised;
static volatile uint32 s_hStream;
static volatile bool s_bActive;
static volatile bool s_bStopRequested;
static char s_szURL[257];
static CVector s_vecPos;
static float s_fRadius = 50.0f;
static bool s_bUsePos;
// written by the game thread each frame, read by the worker
static volatile float s_fRadioVolume;
static volatile bool s_bAudible;
static volatile float s_fDistance;

// radio slider as 0..1, what sa-mp's GetRadioVolume returns
static float GetRadioVolume()
{
    return FrontEndMenuManager.m_PrefsMusicVolume / (float)VOLUME_MAX;
}

static bool Init()
{
    if (s_bInitialised)
        return true;
    if (HIWORD(BASS_GetVersion()) != BASSVERSION)
        return false;
    if (!BASS_Init(-1, 44100, 0, 0, nullptr))
        return false;
    BASS_SetConfigPtr(BASS_CONFIG_NET_AGENT, "SA-MP/0.3");
    BASS_SetConfig(BASS_CONFIG_GVOL_STREAM, (uint32)(GetRadioVolume() * 7000.0f));
    BASS_SetConfig(BASS_CONFIG_NET_PLAYLIST, 1);
    BASS_SetConfig(BASS_CONFIG_NET_TIMEOUT, 10000);
    s_bInitialised = true;
    return true;
}

static void __cdecl Worker(void*)
{
    // blocks while connecting, stop waits for it
    s_hStream = BASS_StreamCreateURL(s_szURL, 0, BASS_STREAM_BLOCK | BASS_STREAM_STATUS | BASS_STREAM_AUTOFREE, nullptr, nullptr);
    if (s_hStream)
        BASS_ChannelPlay(s_hStream, FALSE);
    while (!s_bStopRequested && s_hStream)
    {
        uint32 dwVolume = 0;
        if (s_bAudible)
        {
            if (s_bUsePos)
            {
                if (s_fDistance < s_fRadius)
                    dwVolume = (uint32)(s_fRadioVolume * 8000.0f * (1.0f - s_fDistance / s_fRadius));
            }
            else
                dwVolume = (uint32)(s_fRadioVolume * 7000.0f);
        }
        BASS_SetConfig(BASS_CONFIG_GVOL_STREAM, dwVolume);
        Sleep(20);
    }
    if (s_hStream)
    {
        BASS_ChannelStop(s_hStream);
        BASS_StreamFree(s_hStream);
    }
    s_hStream = 0;
    s_bActive = false;
}

void AudioStreamPlay(const char* szURL, const CVector& vecPos, float fRadius, bool bUsePos)
{
    if (!Init())
        return;
    AudioStreamStop();
    if (GetRadioVolume() <= 0.0f)
        return;
    strncpy(s_szURL, szURL, sizeof(s_szURL) - 1);
    s_szURL[sizeof(s_szURL) - 1] = 0;
    s_vecPos = vecPos;
    s_fRadius = fRadius;
    s_bUsePos = bUsePos;
    // sa-mp.cfg audiomsgoff, toggled by /audiomsg
    if (!(g_pConfig && g_pConfig->GetIntValue("audiomsgoff")) && pChatWindow)
        pChatWindow->AddInfoMessage("Audio stream: %s", s_szURL);
    s_bStopRequested = false;
    s_bAudible = false;
    s_bActive = true;
    if (_beginthread(Worker, 0, nullptr) == (uintptr_t)-1L)
        s_bActive = false;
}

// as sa-mp's CAudioStream::Stop, without waiting the worker drops the stream within a tick
void AudioStreamStop(bool bWait)
{
    if (!s_bInitialised || !s_bActive)
        return;
    s_bStopRequested = true;
    if (bWait)
        while (s_bActive)
            Sleep(2);
}

void AudioStreamProcess()
{
    if (!s_bActive)
        return;
    // sa-mp's ControlGameRadio keeps the game radio off while a stream plays
    // deviation: sa-mp requests station -1, which the radio manager indexes out of its station list; RS_OFF is the
    // same request (no station, no tracks) inside it
    AudioEngine.StartRadio(RS_OFF, 0);
    AudioEngine.StopRadio(nullptr, false);
    s_fRadioVolume = GetRadioVolume();
    float fDistance = 0.0f;
    if (s_bUsePos)
    {
        CPlayerPed* pPed = GetLocalPed();
        fDistance = pPed ? (pPed->GetPosition() - s_vecPos).Magnitude() : s_fRadius;
    }
    s_fDistance = fDistance;
    s_bAudible = !GuiIsMenuVisible() && GetForegroundWindow() == (HWND)PSGLOBAL(m_field0);
}
