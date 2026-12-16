#include "messages.h"

#include "../Core/Camera.h"
#include "../Core/Timer.h"
#include "../Core/controllerconfig.h"
#include "../FrontEnd/hud.h"
#include "../Renderer/RenderZone.h"
#include "../Renderer/font.h"
#include "../Scripts/script.h"

#include <tracy/Tracy.hpp>

#include <stddef.h>
#include <stdio.h>
#include <string.h>

extern float BigMessageInUse[NUM_BIG_MESSAGE_ROWS];
uint32 TextColourTable[7] = {0xffb0b0b0, 0xffff0000, 0xff00ff00, 0xff3979a0, 0xffff00ff, 0xffffff00, 0xff000000};
uint32 BrightTextColourTable[7] = {0xffffffff, 0xffff8080, 0xff80ff80, 0xff8080ff, 0xffff80ff, 0xffffff80, 0xff808080};

CQueuedMessage CMessages::BIGMessages[NUM_BIG_MESSAGE_ROWS][MAX_NUM_BIG_MESSAGES];
CQueuedMessage CMessages::BriefMessages[MAX_NUM_BRIEF_MESSAGES];

void CMessages::Init()
{
    int16 C, Counter2;

    for (C = 0; C < NUM_BIG_MESSAGE_ROWS; C++)
    {
        for (Counter2 = 0; Counter2 < MAX_NUM_BIG_MESSAGES; Counter2++)
        {
            BIGMessages[C][Counter2].pMessage = NULL;
            BIGMessages[C][Counter2].pShortMessage = NULL;
        }
    }

    for (C = 0; C < MAX_NUM_BRIEF_MESSAGES; C++)
    {
        BriefMessages[C].pMessage = NULL;
        BriefMessages[C].pShortMessage = NULL;
    }
}

uint16 CMessages::GetGxtStringLength(char* pGxtString)
{
    char* pCurrChar = pGxtString;
    uint16 StringLength = 0;

    while (*pCurrChar != 0)
    {
        StringLength++;
        pCurrChar++;
    }

    return StringLength;
}

void CMessages::GxtStringCopy(char* pDest, char* pSource, uint16 MaxLength)
{
    uint16 loop = 0;

    if (pSource == NULL)
    {
        while (loop < MaxLength - 1)
        {
            pDest[loop] = 0;
            loop++;
        }
    }
    else
    {
        while (loop < MaxLength - 1 && pSource[loop] != 0)
        {
            pDest[loop] = pSource[loop];
            loop++;
        }
    }

    pDest[loop] = 0;
}

bool CMessages::GxtStringCompare(char* pGxtString1, char* pGxtString2, uint16 NumOfCharsToCompare)
{
    uint16 loop = 0;
    uint16 FirstLength, SecondLength;

    FirstLength = GetGxtStringLength(pGxtString1);
    SecondLength = GetGxtStringLength(pGxtString2);

    if (FirstLength != SecondLength && (FirstLength < NumOfCharsToCompare || SecondLength < NumOfCharsToCompare))
        return false;

    while (pGxtString1[loop] != 0 && loop < NumOfCharsToCompare)
    {
        if (pGxtString1[loop] != pGxtString2[loop])
            return false;

        loop++;
    }

    return true;
}

void CMessages::Process()
{
    ZoneScopedN("CMessages::Process");
    int16 CopyIndex;
    uint16 BigMessageRow;

    for (BigMessageRow = 0; BigMessageRow < NUM_BIG_MESSAGE_ROWS; BigMessageRow++)
    {
        if (BIGMessages[BigMessageRow][0].pMessage != NULL)
        {
            if (CTimer::GetTimeInMilliseconds() > BIGMessages[BigMessageRow][0].WhenStarted + BIGMessages[BigMessageRow][0].Duration)
            {
                BIGMessages[BigMessageRow][0].pMessage = NULL;

                CopyIndex = 0;
                while (CopyIndex < MAX_NUM_BIG_MESSAGES - 1 && BIGMessages[BigMessageRow][CopyIndex + 1].pMessage != NULL)
                {
                    BIGMessages[BigMessageRow][CopyIndex] = BIGMessages[BigMessageRow][CopyIndex + 1];
                    CopyIndex++;
                }

                BIGMessages[BigMessageRow][CopyIndex].pMessage = NULL;

                BIGMessages[BigMessageRow][0].WhenStarted = CTimer::GetTimeInMilliseconds();
            }
        }
    }

    if (BriefMessages[0].pMessage != NULL)
    {
        if (CTimer::GetTimeInMilliseconds() > BriefMessages[0].WhenStarted + BriefMessages[0].Duration)
        {
            BriefMessages[0].pMessage = NULL;

            CopyIndex = 0;
            while (CopyIndex < MAX_NUM_BRIEF_MESSAGES - 1 && BriefMessages[CopyIndex + 1].pMessage != NULL)
            {
                BriefMessages[CopyIndex] = BriefMessages[CopyIndex + 1];
                CopyIndex++;
            }

            BriefMessages[CopyIndex].pMessage = NULL;

            BriefMessages[0].WhenStarted = CTimer::GetTimeInMilliseconds();
        }
    }
}

void CMessages::Display(bool bBeforeFade)
{
    CRenderZone zone("CMessages::Display");
    uint16 BigMessageRow;
    char StringToDisplay[MAX_MESSAGE_LENGTH];

    if (bBeforeFade)
    {
        for (BigMessageRow = 0; BigMessageRow < NUM_BIG_MESSAGE_ROWS; BigMessageRow++)
        {
            InsertNumberInString(BIGMessages[BigMessageRow][0].pMessage, BIGMessages[BigMessageRow][0].NumberToInsert, BIGMessages[BigMessageRow][0].NumberToInsert2,
                                 BIGMessages[BigMessageRow][0].NumberToInsert3, BIGMessages[BigMessageRow][0].NumberToInsert4, BIGMessages[BigMessageRow][0].NumberToInsert5,
                                 BIGMessages[BigMessageRow][0].NumberToInsert6, StringToDisplay);

            InsertStringInString(StringToDisplay, BIGMessages[BigMessageRow][0].pShortMessage);
            InsertPlayerControlKeysInString(StringToDisplay);
            CHud::SetBigMessage(StringToDisplay, BigMessageRow);
        }
    }

    if (bBeforeFade == CTheScripts::bDrawSubtitlesBeforeFade)
    {
        InsertNumberInString(BriefMessages[0].pMessage, BriefMessages[0].NumberToInsert, BriefMessages[0].NumberToInsert2, BriefMessages[0].NumberToInsert3,
                             BriefMessages[0].NumberToInsert4, BriefMessages[0].NumberToInsert5, BriefMessages[0].NumberToInsert6, StringToDisplay);

        InsertStringInString(StringToDisplay, BriefMessages[0].pShortMessage);
        InsertPlayerControlKeysInString(StringToDisplay);

        CHud::SetMessage(StringToDisplay);
    }
}

void CMessages::AddMessage(char* pText, uint32 Duration, uint16 Colour)
{
    int16 Index;
    char TestString[MAX_MESSAGE_LENGTH * 2];

    GxtStringCopy(TestString, pText, MAX_MESSAGE_LENGTH);
    InsertPlayerControlKeysInString(TestString);
    GetGxtStringLength(TestString);

    Index = 0;
    while (Index < MAX_NUM_BRIEF_MESSAGES && BriefMessages[Index].pMessage != NULL)
        Index++;

    if (Index < MAX_NUM_BRIEF_MESSAGES)
    {
        BriefMessages[Index].pMessage = pText;
        BriefMessages[Index].Colour = Colour;
        BriefMessages[Index].Duration = Duration;
        BriefMessages[Index].WhenStarted = CTimer::GetTimeInMilliseconds();
        BriefMessages[Index].NumberToInsert = -1;
        BriefMessages[Index].NumberToInsert2 = -1;
        BriefMessages[Index].NumberToInsert3 = -1;
        BriefMessages[Index].NumberToInsert4 = -1;
        BriefMessages[Index].NumberToInsert5 = -1;
        BriefMessages[Index].NumberToInsert6 = -1;
        BriefMessages[Index].pShortMessage = NULL;
    }
}

void CMessages::AddMessageJumpQ(char* pText, uint32 Duration, uint16 Colour)
{
    char TestString[MAX_MESSAGE_LENGTH * 2];

    GxtStringCopy(TestString, pText, MAX_MESSAGE_LENGTH);
    InsertPlayerControlKeysInString(TestString);
    GetGxtStringLength(TestString);

    BriefMessages[0].pMessage = pText;
    BriefMessages[0].Colour = Colour;
    BriefMessages[0].Duration = Duration;
    BriefMessages[0].WhenStarted = CTimer::GetTimeInMilliseconds();
    BriefMessages[0].NumberToInsert = -1;
    BriefMessages[0].NumberToInsert2 = -1;
    BriefMessages[0].NumberToInsert3 = -1;
    BriefMessages[0].NumberToInsert4 = -1;
    BriefMessages[0].NumberToInsert5 = -1;
    BriefMessages[0].NumberToInsert6 = -1;
    BriefMessages[0].pShortMessage = NULL;
}

void CMessages::ClearMessages(bool bIgnoreMissionTitle)
{
    int16 C, Counter2;

    for (C = 0; C < NUM_BIG_MESSAGE_ROWS; C++)
    {
        if (!bIgnoreMissionTitle || (C != BIG_MESSAGE_TITLE && C != BIG_MESSAGE_5))
        {
            for (Counter2 = 0; Counter2 < MAX_NUM_BIG_MESSAGES; Counter2++)
            {
                BIGMessages[C][Counter2].pMessage = NULL;
                BIGMessages[C][Counter2].pShortMessage = NULL;
            }
        }
    }

    for (C = 0; C < MAX_NUM_BRIEF_MESSAGES; C++)
    {
        BriefMessages[C].pMessage = NULL;
        BriefMessages[C].pShortMessage = NULL;
    }
}

void CMessages::ClearSmallMessagesOnly()
{
    int16 C;
    for (C = 0; C < MAX_NUM_BRIEF_MESSAGES; C++)
    {
        BriefMessages[C].pMessage = NULL;
        BriefMessages[C].pShortMessage = NULL;
    }
}

void CMessages::AddBigMessage(char* pText, uint32 Duration, uint16 Row)
{
    char TestString[MAX_MESSAGE_LENGTH * 2];

    GxtStringCopy(TestString, pText, MAX_MESSAGE_LENGTH);
    InsertPlayerControlKeysInString(TestString);
    GetGxtStringLength(TestString);

    BIGMessages[Row][0].pMessage = pText;
    BIGMessages[Row][0].Colour = 0;
    BIGMessages[Row][0].Duration = Duration;
    BIGMessages[Row][0].WhenStarted = CTimer::GetTimeInMilliseconds();
    BIGMessages[Row][0].NumberToInsert = -1;
    BIGMessages[Row][0].NumberToInsert2 = -1;
    BIGMessages[Row][0].NumberToInsert3 = -1;
    BIGMessages[Row][0].NumberToInsert4 = -1;
    BIGMessages[Row][0].NumberToInsert5 = -1;
    BIGMessages[Row][0].NumberToInsert6 = -1;
    BIGMessages[Row][0].pShortMessage = NULL;
}

void CMessages::InsertNumberInString(char* pOriginalString, int32 NumberToInsert, int32 NumberToInsert2, int32 NumberToInsert3, int32 NumberToInsert4, int32 NumberToInsert5,
                                     int32 NumberToInsert6, char* pNewString)
{
    char NumberAsAsciiString[10];
    char NumberAsGxtString[10];
    uint32 NumberStringLength, OriginalStringLength, UpdatedStringLength;
    uint32 CharLoop, NewCharLoop, NumberCharLoop;
    char* pCurrChar;
    uint8 NumberOfNumbersInserted;

    if (pOriginalString == NULL)
    {
        pNewString[0] = 0;
        return;
    }

    NumberOfNumbersInserted = 0;
    StrPrintf(NumberAsAsciiString, "%d", NumberToInsert);
    NumberStringLength = (uint32)strlen(NumberAsAsciiString);
    AsciiToGxtChar(NumberAsAsciiString, NumberAsGxtString);

    OriginalStringLength = 0;
    pCurrChar = pOriginalString;
    while (*pCurrChar != 0)
    {
        OriginalStringLength++;
        pCurrChar++;
    }

    UpdatedStringLength = OriginalStringLength;

    NewCharLoop = 0;
    CharLoop = 0;
    while (CharLoop < UpdatedStringLength)
    {
        if (pOriginalString[CharLoop] == '~' && pOriginalString[CharLoop + 1] == '1' && pOriginalString[CharLoop + 2] == '~')
        {
            CharLoop += 3;
            for (NumberCharLoop = 0; NumberCharLoop < NumberStringLength; NumberCharLoop++)
            {
                pNewString[NewCharLoop++] = NumberAsGxtString[NumberCharLoop];
            }

            NumberOfNumbersInserted++;

            switch (NumberOfNumbersInserted)
            {
                case 1:
                    StrPrintf(NumberAsAsciiString, "%d", NumberToInsert2);
                    break;
                case 2:
                    StrPrintf(NumberAsAsciiString, "%d", NumberToInsert3);
                    break;
                case 3:
                    StrPrintf(NumberAsAsciiString, "%d", NumberToInsert4);
                    break;
                case 4:
                    StrPrintf(NumberAsAsciiString, "%d", NumberToInsert5);
                    break;
                case 5:
                    StrPrintf(NumberAsAsciiString, "%d", NumberToInsert6);
                    break;
            }

            NumberStringLength = (uint32)strlen(NumberAsAsciiString);
            AsciiToGxtChar(NumberAsAsciiString, NumberAsGxtString);
        }
        else
        {
            pNewString[NewCharLoop++] = pOriginalString[CharLoop++];
        }
    }

    pNewString[NewCharLoop] = 0;
}

void CMessages::InsertStringInString(char* pBigString, char* pSmallString)
{
    char TotalString[MAX_MESSAGE_LENGTH];
    uint8 NumberOfSubstringsInserted;
    uint16 BigStringLength, SmallStringLength, TotalLength;
    uint16 CharLoop, NewCharLoop, SmallStringCharLoop;
    char* pCurrChar;

    if (pBigString == NULL || pSmallString == NULL)
        return;

    pCurrChar = pBigString;
    BigStringLength = 0;
    SmallStringLength = 0;
    while (*pCurrChar != 0)
    {
        BigStringLength++;
        pCurrChar++;
    }

    pCurrChar = pSmallString;
    while (*pCurrChar != 0)
    {
        SmallStringLength++;
        pCurrChar++;
    }

    TotalLength = (BigStringLength + SmallStringLength);

    NumberOfSubstringsInserted = 0;
    CharLoop = 0;
    NewCharLoop = 0;
    while (NewCharLoop < TotalLength)
    {
        if (pBigString[CharLoop] == '~' && pBigString[CharLoop + 1] == 'a' && pBigString[CharLoop + 2] == '~')
        {
            NumberOfSubstringsInserted++;
            CharLoop += 3;

            for (SmallStringCharLoop = 0; SmallStringCharLoop < SmallStringLength; SmallStringCharLoop++)
            {
                TotalString[NewCharLoop++] = pSmallString[SmallStringCharLoop];
            }
        }
        else
        {
            TotalString[NewCharLoop++] = pBigString[CharLoop++];
        }
    }

    TotalString[NewCharLoop] = 0;

    for (NewCharLoop = 0; NewCharLoop < TotalLength; NewCharLoop++)
    {
        pBigString[NewCharLoop] = TotalString[NewCharLoop];
    }

    while (NewCharLoop < MAX_MESSAGE_LENGTH)
    {
        pBigString[NewCharLoop] = 0;
        NewCharLoop++;
    }
}

void CMessages::InsertPlayerControlKeysInString(char* pString)
{
    char TotalString[MAX_MESSAGE_LENGTH];
    char KeyString[MAX_MESSAGE_LENGTH];
    uint16 StringLength, TotalLength, KeyLength, NameLength;
    uint16 CharLoop, NewCharLoop, Action, KeyLoop;
    bool Found;

    if (pString == NULL)
        return;

    char* pCurrChar;
    StringLength = 0;
    pCurrChar = pString;
    while (*pCurrChar != 0)
    {
        StringLength++;
        pCurrChar++;
    }

    memset(KeyString, 0, sizeof(KeyString));

    NewCharLoop = 0;
    CharLoop = 0;
    while (CharLoop < StringLength)
    {
        if (pString[CharLoop] == '~' && pString[CharLoop + 1] == 'k' && pString[CharLoop + 2] == '~')
        {
            CharLoop += 4;
            Found = false;

            for (Action = 0; Action < NUM_OF_CONTROLLER_ACTIONS && !Found; Action++)
            {
                pCurrChar = ControlsManager.m_arrControllerActionName[Action];
                NameLength = 0;
                while (*pCurrChar != 0)
                {
                    NameLength++;
                    pCurrChar++;
                }

                if (NameLength > 0 && GxtStringCompare(&pString[CharLoop], ControlsManager.m_arrControllerActionName[Action], NameLength) && pString[CharLoop + NameLength] == '~')
                {
                    Found = true;
                    ControlsManager.GetGxtStringOfCommandKeys(Action, KeyString, MAX_MESSAGE_LENGTH);
                    CharLoop += NameLength + 1;
                    KeyLength = GetGxtStringLength(KeyString);

                    for (KeyLoop = 0; KeyLoop < KeyLength; KeyLoop++)
                    {
                        if (NewCharLoop < MAX_MESSAGE_LENGTH - 1)
                            TotalString[NewCharLoop++] = KeyString[KeyLoop];
                        KeyString[KeyLoop] = 0;
                    }
                }
            }
        }
        else if (NewCharLoop < MAX_MESSAGE_LENGTH - 1)
        {
            TotalString[NewCharLoop++] = pString[CharLoop++];
        }
        else
            break;
    }

    TotalString[NewCharLoop] = 0;
    TotalLength = GetGxtStringLength(TotalString);

    for (NewCharLoop = 0; NewCharLoop < TotalLength; NewCharLoop++)
    {
        pString[NewCharLoop] = TotalString[NewCharLoop];
    }

    while (NewCharLoop < MAX_MESSAGE_LENGTH)
    {
        pString[NewCharLoop] = 0;
        NewCharLoop++;
    }
}

void CMessages::AddMessageWithNumber(char* pText, uint32 Duration, uint16 Colour, int32 NumToInsert, int32 NumToInsert2, int32 NumToInsert3, int32 NumToInsert4, int32 NumToInsert5,
                                     int32 NumToInsert6)
{
    int16 Index;
    char TestString[MAX_MESSAGE_LENGTH * 2];

    InsertNumberInString(pText, NumToInsert, NumToInsert2, NumToInsert3, NumToInsert4, NumToInsert5, NumToInsert6, TestString);
    InsertPlayerControlKeysInString(TestString);
    GetGxtStringLength(TestString);

    Index = 0;
    while (Index < MAX_NUM_BRIEF_MESSAGES && BriefMessages[Index].pMessage != NULL)
        Index++;

    if (Index < MAX_NUM_BRIEF_MESSAGES)
    {
        BriefMessages[Index].pMessage = pText;
        BriefMessages[Index].Colour = Colour;
        BriefMessages[Index].Duration = Duration;
        BriefMessages[Index].WhenStarted = CTimer::GetTimeInMilliseconds();
        BriefMessages[Index].NumberToInsert = NumToInsert;
        BriefMessages[Index].NumberToInsert2 = NumToInsert2;
        BriefMessages[Index].NumberToInsert3 = NumToInsert3;
        BriefMessages[Index].NumberToInsert4 = NumToInsert4;
        BriefMessages[Index].NumberToInsert5 = NumToInsert5;
        BriefMessages[Index].NumberToInsert6 = NumToInsert6;
        BriefMessages[Index].pShortMessage = NULL;
    }
}

void CMessages::AddMessageJumpQWithNumber(char* pText, uint32 Duration, uint16 Colour, int32 NumToInsert, int32 NumToInsert2, int32 NumToInsert3, int32 NumToInsert4,
                                          int32 NumToInsert5, int32 NumToInsert6)
{
    char TestString[MAX_MESSAGE_LENGTH * 2];

    InsertNumberInString(pText, NumToInsert, NumToInsert2, NumToInsert3, NumToInsert4, NumToInsert5, NumToInsert6, TestString);
    InsertPlayerControlKeysInString(TestString);
    GetGxtStringLength(TestString);

    BriefMessages[0].pMessage = pText;
    BriefMessages[0].Colour = Colour;
    BriefMessages[0].Duration = Duration;
    BriefMessages[0].WhenStarted = CTimer::GetTimeInMilliseconds();
    BriefMessages[0].NumberToInsert = NumToInsert;
    BriefMessages[0].NumberToInsert2 = NumToInsert2;
    BriefMessages[0].NumberToInsert3 = NumToInsert3;
    BriefMessages[0].NumberToInsert4 = NumToInsert4;
    BriefMessages[0].NumberToInsert5 = NumToInsert5;
    BriefMessages[0].NumberToInsert6 = NumToInsert6;
    BriefMessages[0].pShortMessage = NULL;
}

void CMessages::AddBigMessageWithNumber(char* pText, uint32 Duration, uint16 Row, int32 NumToInsert, int32 NumToInsert2, int32 NumToInsert3, int32 NumToInsert4, int32 NumToInsert5,
                                        int32 NumToInsert6)
{
    char TestString[MAX_MESSAGE_LENGTH * 2];

    InsertNumberInString(pText, NumToInsert, NumToInsert2, NumToInsert3, NumToInsert4, NumToInsert5, NumToInsert6, TestString);
    InsertPlayerControlKeysInString(TestString);
    GetGxtStringLength(TestString);

    BIGMessages[Row][0].pMessage = pText;
    BIGMessages[Row][0].Colour = 0;
    BIGMessages[Row][0].Duration = Duration;
    BIGMessages[Row][0].WhenStarted = CTimer::GetTimeInMilliseconds();
    BIGMessages[Row][0].NumberToInsert = NumToInsert;
    BIGMessages[Row][0].NumberToInsert2 = NumToInsert2;
    BIGMessages[Row][0].NumberToInsert3 = NumToInsert3;
    BIGMessages[Row][0].NumberToInsert4 = NumToInsert4;
    BIGMessages[Row][0].NumberToInsert5 = NumToInsert5;
    BIGMessages[Row][0].NumberToInsert6 = NumToInsert6;
    BIGMessages[Row][0].pShortMessage = NULL;
}

void CMessages::AddMessageJumpQWithString(char* pText, uint32 Duration, uint16 Colour, char* pShortText)
{
    char TestString[MAX_MESSAGE_LENGTH * 2];

    GxtStringCopy(TestString, pText, MAX_MESSAGE_LENGTH);
    InsertStringInString(TestString, pShortText);
    InsertPlayerControlKeysInString(TestString);
    GetGxtStringLength(TestString);

    BriefMessages[0].pMessage = pText;
    BriefMessages[0].Colour = Colour;
    BriefMessages[0].Duration = Duration;
    BriefMessages[0].WhenStarted = CTimer::GetTimeInMilliseconds();
    BriefMessages[0].NumberToInsert = -1;
    BriefMessages[0].NumberToInsert2 = -1;
    BriefMessages[0].NumberToInsert3 = -1;
    BriefMessages[0].NumberToInsert4 = -1;
    BriefMessages[0].NumberToInsert5 = -1;
    BriefMessages[0].NumberToInsert6 = -1;
    BriefMessages[0].pShortMessage = pShortText;
}

void CMessages::ClearThisPrint(char* pText)
{
    int16 CopyIndex, Index;
    bool bAStringHasBeenCleared, bStringsMatch;
    char *HandyBriefPointer, *HandyTextToClearPointer;

    bAStringHasBeenCleared = true;

    while (bAStringHasBeenCleared)
    {
        bAStringHasBeenCleared = false;
        bStringsMatch = false;
        Index = 0;

        while (Index < MAX_NUM_BRIEF_MESSAGES && BriefMessages[Index].pMessage != NULL && !bStringsMatch)
        {
            HandyBriefPointer = BriefMessages[Index].pMessage;
            HandyTextToClearPointer = pText;

            while (*HandyBriefPointer == *HandyTextToClearPointer && !bStringsMatch)
            {
                HandyBriefPointer++;
                HandyTextToClearPointer++;

                if (*HandyTextToClearPointer == 0 && *HandyBriefPointer == 0)
                {
                    bStringsMatch = true;
                    bAStringHasBeenCleared = true;
                }
            }

            if (!bStringsMatch)
                Index++;
        }

        if (bStringsMatch)
        {
            if (Index == 0)
            {
                BriefMessages[0].pMessage = NULL;

                CopyIndex = 0;
                while (CopyIndex < MAX_NUM_BRIEF_MESSAGES - 1 && BriefMessages[CopyIndex + 1].pMessage != NULL)
                {
                    BriefMessages[CopyIndex] = BriefMessages[CopyIndex + 1];
                    CopyIndex++;
                }

                BriefMessages[CopyIndex].pMessage = NULL;

                BriefMessages[0].WhenStarted = CTimer::GetTimeInMilliseconds();
            }
            else
            {
                BriefMessages[Index].pMessage = NULL;

                CopyIndex = Index;
                while (CopyIndex < MAX_NUM_BRIEF_MESSAGES - 1 && BriefMessages[CopyIndex + 1].pMessage != NULL)
                {
                    BriefMessages[CopyIndex] = BriefMessages[CopyIndex + 1];
                    CopyIndex++;
                }

                BriefMessages[CopyIndex].pMessage = NULL;
            }
        }
    }
}

void CMessages::ClearThisBigPrintNow(uint32 Row)
{
    if (BIGMessages[Row][0].pMessage != NULL)
    {
        ClearThisBigPrint(BIGMessages[Row][0].pMessage);
    }

    CHud::m_BigMessage[Row][0] = 0;
    BigMessageInUse[Row] = 0.0f;
}

void CMessages::ClearThisBigPrint(char* pText)
{
    int16 CopyIndex, Index, RowIndex;
    bool bAStringHasBeenCleared, bStringsMatch;
    char *HandyTextToClearPointer, *HandyBIGPointer;

    bAStringHasBeenCleared = true;

    while (bAStringHasBeenCleared)
    {
        bAStringHasBeenCleared = false;
        bStringsMatch = false;
        RowIndex = 0;
        Index = 0;

        while (RowIndex < NUM_BIG_MESSAGE_ROWS && Index < MAX_NUM_BIG_MESSAGES && !bStringsMatch)
        {
            if (BIGMessages[RowIndex][Index].pMessage != NULL)
            {
                HandyBIGPointer = BIGMessages[RowIndex][Index].pMessage;
                HandyTextToClearPointer = pText;

                while (*HandyBIGPointer == *HandyTextToClearPointer && !bStringsMatch)
                {
                    HandyBIGPointer++;
                    HandyTextToClearPointer++;

                    if (*HandyTextToClearPointer == 0 && *HandyBIGPointer == 0)
                    {
                        bStringsMatch = true;
                        bAStringHasBeenCleared = true;
                    }
                }
            }

            if (!bStringsMatch)
            {
                Index++;
                if (Index == MAX_NUM_BIG_MESSAGES)
                {
                    Index = 0;
                    RowIndex++;
                }
            }
        }

        if (bStringsMatch)
        {
            if (Index == 0)
            {
                BIGMessages[RowIndex][0].pMessage = NULL;

                CopyIndex = 0;
                while (CopyIndex < MAX_NUM_BIG_MESSAGES - 1 && BIGMessages[RowIndex][CopyIndex + 1].pMessage != NULL)
                {
                    BIGMessages[RowIndex][CopyIndex] = BIGMessages[RowIndex][CopyIndex + 1];
                    CopyIndex++;
                }

                BIGMessages[RowIndex][CopyIndex].pMessage = NULL;

                BIGMessages[RowIndex][0].WhenStarted = CTimer::GetTimeInMilliseconds();
            }
            else
            {
                BIGMessages[RowIndex][Index].pMessage = NULL;

                CopyIndex = Index;
                while (CopyIndex < MAX_NUM_BIG_MESSAGES - 1 && BIGMessages[RowIndex][CopyIndex + 1].pMessage != NULL)
                {
                    BIGMessages[RowIndex][CopyIndex] = BIGMessages[RowIndex][CopyIndex + 1];
                    CopyIndex++;
                }

                BIGMessages[RowIndex][CopyIndex].pMessage = NULL;
            }
        }
    }
}

void CMessages::ClearAllMessagesDisplayedByGame(bool bIgnoreMissionTitle)
{
    ClearMessages(bIgnoreMissionTitle);
    CHud::GetRidOfAllHudMessages(bIgnoreMissionTitle);
}

void CMessages::AddBigMessageQ(char* pText, uint32 Duration, uint16 Row)
{
    int16 Index;
    char TestString[MAX_MESSAGE_LENGTH * 2];

    GxtStringCopy(TestString, pText, MAX_MESSAGE_LENGTH);
    InsertPlayerControlKeysInString(TestString);
    GetGxtStringLength(TestString);

    Index = 0;
    while (Index < MAX_NUM_BIG_MESSAGES && BIGMessages[Row][Index].pMessage != NULL)
        Index++;

    if (Index < MAX_NUM_BIG_MESSAGES)
    {
        BIGMessages[Row][Index].pMessage = pText;
        BIGMessages[Row][Index].Colour = 0;
        BIGMessages[Row][Index].Duration = Duration;
        BIGMessages[Row][Index].WhenStarted = CTimer::GetTimeInMilliseconds();
        BIGMessages[Row][Index].NumberToInsert = -1;
        BIGMessages[Row][Index].NumberToInsert2 = -1;
        BIGMessages[Row][Index].NumberToInsert3 = -1;
        BIGMessages[Row][Index].NumberToInsert4 = -1;
        BIGMessages[Row][Index].NumberToInsert5 = -1;
        BIGMessages[Row][Index].NumberToInsert6 = -1;
        BIGMessages[Row][Index].pShortMessage = NULL;
    }
}
