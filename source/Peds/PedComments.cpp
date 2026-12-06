#include "../Audio/AEPedSpeechAudioEntity.h"
#include "../Audio/PC/GameAudioEvents.h"
#include "../Vehicles/handlingMgr.h"
#include "Ped.h"

bool CPed::GetPedTalking()
{
    return m_PedSpeechAudioEntity.GetPedTalking();
}

void CPed::DisablePedSpeech(int16 Curtail)
{
    m_PedSpeechAudioEntity.DisablePedSpeech(Curtail);
}

void CPed::EnablePedSpeech()
{
    m_PedSpeechAudioEntity.EnablePedSpeech();
}

void CPed::DisablePedSpeechForScriptSpeech(int16 Curtail)
{
    m_PedSpeechAudioEntity.DisablePedSpeechForScriptSpeech(Curtail);
}

void CPed::EnablePedSpeechForScriptSpeech()
{
    m_PedSpeechAudioEntity.EnablePedSpeechForScriptSpeech();
}

bool CPed::CanPedHoldConversation()
{
    return m_PedSpeechAudioEntity.CanPedHoldConversation();
}

int16 CPed::Say(uint16 Phrase, uint32 StartTimeDelay, float Probability, bool bOverideSilence, bool bForceAudible, bool bFrontEnd)
{
    if (Phrase != 0)
        return m_PedSpeechAudioEntity.AddSayEvent(AUDIO_EVENT_SPEECH_PED, Phrase, StartTimeDelay, Probability, bOverideSilence, bForceAudible, bFrontEnd);

    return -1;
}
