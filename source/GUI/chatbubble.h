#pragma once

#include <windows.h>

#define MAX_CHAT_BUBBLES 1004

struct ChatBubbleEntry
{
    BOOL active;
    // utf-8, 144 characters and the line breaks
    char text[640];
    DWORD created, lifespan, color;
    float drawDistance;
    int rows;
};

class CChatBubble
{
public:
    ChatBubbleEntry m_entries[MAX_CHAT_BUBBLES];

    CChatBubble();
    // color is rgba as sent by RPC_ChatBubble
    void Add(WORD player, const char* text, DWORD color, float drawDistance, int lifespan);
    void Draw();
};

extern CChatBubble* pChatBubble;
