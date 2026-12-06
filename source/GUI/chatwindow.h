#pragma once

#include <windows.h>

#include "../platform/platform.h"

#include <time.h>

class CFonts;
class CDXUTDialog;
class CDXUTScrollBar;

#define CHAT_WINDOW_MODE_OFF 0
#define CHAT_WINDOW_MODE_LIGHT 1
#define CHAT_WINDOW_MODE_FULL 2

class CChatWindow
{
public:
    enum EntryType
    {
        ENTRY_TYPE_NONE = 0,
        ENTRY_TYPE_CHAT = 2,
        ENTRY_TYPE_INFO = 4,
        ENTRY_TYPE_DEBUG = 8
    };
    enum
    {
        MAX_MESSAGES = 100,
        MAX_LINE_LENGTH = 72,
        MAX_MESSAGE_LENGTH = 144
    };
    struct ChatEntry
    {
        time_t timestamp;
        // utf-8, the lengths above are in characters
        char prefix[24 * PLAT_UTF8_MAX_CHAR + 2];
        char text[MAX_MESSAGE_LENGTH * PLAT_UTF8_MAX_CHAR + 1];
        int type;
        uint32 textColor, prefixColor;
    };

    unsigned int m_nPageSize;
    int m_nMode;
    bool m_bTimestamps;
    bool m_bDoesLogExist;
    char m_szLogPath[MAX_PATH];
    CDXUTDialog* m_pGameUi;
    CDXUTScrollBar* m_pScrollbar;
    uint32 m_textColor, m_infoColor, m_debugColor;
    long m_nWindowBottom;
    ChatEntry m_entry[MAX_MESSAGES];
    CFonts* m_pFontRenderer;
    long m_nCharHeight, m_nTimestampWidth;

    CChatWindow(CFonts* fonts, const char* logPath);
    ~CChatWindow();

    int GetMode()
    {
        return m_nMode;
    }
    void SwitchMode();
    void RecalcFontSize();
    void SetTimestamps(uint8 enabled)
    {
        m_bTimestamps = enabled != 0;
    }
    uint8 GetTimestamps()
    {
        return m_bTimestamps;
    }

    void ResetDialogControls(CDXUTDialog* dialog);
    void UpdateScrollbar();
    void SetPageSize(int size);
    void PageUp();
    void PageDown();
    void ScrollToBottom();
    void Scroll(int delta);

    void FilterOutInvalidChars(char* text);
    void PushBack();
    void Log(int type, const char* text, const char* prefix);
    void AddEntry(int type, const char* text, const char* prefix, uint32 color, uint32 prefixColor);

    // samp api used by the netcode
    void AddChatMessage(const char* prefix, uint32 prefixColor, const char* text);
    // color is rgba as sent by the server
    void AddClientMessage(uint32 color, const char* text);
    void AddMessage(uint32 color, const char* text)
    {
        AddClientMessage(color, text);
    }
    void AddInfoMessage(const char* format, ...);
    void AddDebugMessage(const char* format, ...);

    void RenderEntry(const char* text, RECT rect, uint32 color);
    void Render();
    void Draw();
};

// the reconstruction's class name
typedef CChatWindow CChat;

int ChatPrepareMessage(char* text, int maximumLength, int size);

extern CChatWindow* pChatWindow;
