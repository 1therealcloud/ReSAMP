#include "GameText.h"

#include "messages.h"

#include <string.h>

void DisplayGameText(const char* szText, int iTime, int iStyle)
{
    if (iStyle < 0 || iStyle > 6 || !szText)
        return;
    // AddBigMessage keeps the pointer
    static char s_szText[7][513];
    CMessages::ClearMessages(false);
    strncpy_s(s_szText[iStyle], szText, _TRUNCATE);
    CMessages::AddBigMessage(s_szText[iStyle], iTime, (UInt16)iStyle);
}
