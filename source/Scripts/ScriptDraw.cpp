#include "ScriptDraw.h"

#include "../FrontEnd/Frontend.h"
#include "../Text/messages.h"
#include "../Text/text.h"
#include "ScriptState.h"

void CScriptDraw::PrintNow(const char* pKey, int Time, int Flag)
{
    char* pString = TheText.Get(pKey);
    // "~z~" lines are subtitles
    if (!pString || pString[0] != '~' || pString[1] != 'z' || pString[2] != '~' || FrontEndMenuManager.m_PrefsShowSubtitles)
        CMessages::AddMessageJumpQ(pString, Time, Flag, CScriptState::bAddNextMessageToPreviousBriefs != FALSE);
    CScriptState::bAddNextMessageToPreviousBriefs = true;
}
