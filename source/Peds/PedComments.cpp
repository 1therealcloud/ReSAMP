#include "../Audio/AEPedSpeechAudioEntity.h"
#include "../Audio/PC/GameAudioEvents.h"
#include "../Vehicles/handlingMgr.h"
#include "Ped.h"

bool CPed::GetPedTalking()
{
    return m_PedSpeechAudioEntity.GetPedTalking();
}

void CPed::DisablePedSpeech(Int16 Curtail)
{
    m_PedSpeechAudioEntity.DisablePedSpeech(Curtail);
}

void CPed::EnablePedSpeech()
{
    m_PedSpeechAudioEntity.EnablePedSpeech();
}

void CPed::DisablePedSpeechForScriptSpeech(Int16 Curtail)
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

Int16 CPed::Say(UInt16 Phrase, UInt32 StartTimeDelay, float Probability, bool bOverideSilence, bool bForceAudible, bool bFrontEnd)
{
    if (Phrase != 0)
        return m_PedSpeechAudioEntity.AddSayEvent(AUDIO_EVENT_SPEECH_PED, Phrase, StartTimeDelay, Probability, bOverideSilence, bForceAudible, bFrontEnd);

    return -1;
}
