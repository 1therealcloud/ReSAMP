#include "ScriptDraw.h"

#include "../Core/General.h"
#include "../FrontEnd/Frontend.h"
#include "../FrontEnd/hud.h"
#include "../Renderer/font.h"
#include "../RwStuff/TxdStore.h"
#include "../Text/messages.h"
#include "../Text/text.h"
#include "../skeleton/skeleton.h"
#include "ScriptState.h"

#include <string.h>

// for now the lines and rectangles go through the interpreter's per-frame arrays, which CHud::DrawScriptText draws
// and CScriptState::Process clears while UseTextCommands is set

static void UseTextCommands()
{
    if (CScriptState::UseTextCommands == 0)
        CScriptState::UseTextCommands = 1;
}

void CScriptDraw::PrintNow(const char* pKey, int Time, int Flag)
{
    char* pString = TheText.Get(pKey);
    // "~z~" lines are subtitles
    if (!pString || pString[0] != '~' || pString[1] != 'z' || pString[2] != '~' || FrontEndMenuManager.m_PrefsShowSubtitles)
        CMessages::AddMessageJumpQ(pString, Time, Flag, CScriptState::bAddNextMessageToPreviousBriefs != FALSE);
    CScriptState::bAddNextMessageToPreviousBriefs = true;
}

intro_text_line& CScriptDraw::TextStyle()
{
    static intro_text_line Overflow;
    UseTextCommands();
    if (CScriptState::NumberOfIntroTextLinesThisFrame >= NUM_INTRO_TEXT_LINES)
        return Overflow;
    return CScriptState::IntroTextLines[CScriptState::NumberOfIntroTextLinesThisFrame];
}

static intro_script_rectangle* NextRectangle(float MinX, float MinY, float MaxX, float MaxY)
{
    if (CScriptState::NumberOfIntroRectanglesThisFrame >= NUM_INTRO_RECTANGLES)
        return NULL;
    UseTextCommands();
    intro_script_rectangle* pRect = &CScriptState::IntroRectangles[CScriptState::NumberOfIntroRectanglesThisFrame++];
    pRect->ScriptRectMinX = MinX * (RsGlobal.screenWidth * (1.0f / DEFAULT_SCREEN_WIDTH));
    pRect->ScriptRectMinY = MinY * (RsGlobal.screenHeight * (1.0f / DEFAULT_SCREEN_HEIGHT));
    pRect->ScriptRectMaxX = MaxX * (RsGlobal.screenWidth * (1.0f / DEFAULT_SCREEN_WIDTH));
    pRect->ScriptRectMaxY = MaxY * (RsGlobal.screenHeight * (1.0f / DEFAULT_SCREEN_HEIGHT));
    pRect->ScriptRectRotation = 0.0f;
    pRect->ScriptSpriteIndex = -1;
    pRect->pTitle[0] = '\0';
    return pRect;
}

void CScriptDraw::Sprite(int Slot, float CentreX, float CentreY, float Width, float Height, CRGBA Colour)
{
    Width *= 0.5f;
    Height *= 0.5f;
    intro_script_rectangle* pRect = NextRectangle(CentreX - Width, CentreY - Height, CentreX + Width, CentreY + Height);
    if (pRect == NULL)
        return;
    pRect->eWindowType = WINDOW_SPRITE_NO_ROTATION;
    pRect->ScriptSpriteIndex = Slot - 1;
    pRect->ScriptRectColour = Colour;
}
