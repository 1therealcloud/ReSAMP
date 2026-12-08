#include "../Audio/AEPedSpeechAudioEntity.h"
#include "../Audio/PC/GameAudioEvents.h"
#include "../Vehicles/handlingMgr.h"
#include "Ped.h"

int16 CPed::Say(uint16 Phrase, uint32 StartTimeDelay, float Probability, bool bOverideSilence, bool bForceAudible, bool bFrontEnd)
{
    if (Phrase != 0)
        return m_PedSpeechAudioEntity.AddSayEvent(AUDIO_EVENT_SPEECH_PED, Phrase, StartTimeDelay, Probability, bForceAudible, bFrontEnd);

    return -1;
}
