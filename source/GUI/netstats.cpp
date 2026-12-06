#include "netstats.h"

#include "DXUT/fontrender.h"
#include "DXUT/guibase.h"
#include "netapi.h"

#include <psapi.h>
#include <stdio.h>
#include <string.h>

#pragma comment(lib, "psapi.lib")

CNetStats* pNetStats;
CSvrNetStats* pSvrNetStats;

static char s_netStatsDisplay[16384];

// samp: title then one DrawText per newline terminated line, no backdrop
static void DrawStatsBox(const char* title, const char* body)
{
    static char line[16384];
    FontSize probe = pDefaultFont->GetTextScreenSize("Y", 0);
    int right = GuiScreenWidth() - 150;
    RECT rtitle = {10, 10, right, 10 + probe.cy};
    pDefaultFont->DrawText(title, rtitle, 0xff8888ee, true);
    int top = 10 + probe.cy, bottom = 10 + probe.cy * 2;
    int used = 0;
    for (const char* text = body; *text && used < (int)sizeof(line) - 1; ++text)
    {
        line[used] = *text;
        if (*text == '\n')
        {
            line[used] = 0;
            RECT rline = {10, top, right, bottom};
            pDefaultFont->DrawText(line, rline, 0xffffffff, true);
            top += probe.cy;
            bottom += probe.cy;
            used = 0;
        }
        else
            ++used;
    }
}

CNetStats::CNetStats() : m_bVisible(FALSE) {}

void CNetStats::Draw()
{
    if (!m_bVisible)
        return;
    s_netStatsDisplay[0] = 0;
    // sa-mp's lines: rates, pools, send rate, streaming memory, process memory, then raknet's
    if (!NetGetStatsHeader(s_netStatsDisplay, sizeof(s_netStatsDisplay)))
        return;
    char line[512];
    PROCESS_MEMORY_COUNTERS memory;
    memset(&memory, 0, sizeof(memory));
    if (GetProcessMemoryInfo(GetCurrentProcess(), &memory, sizeof(memory)))
    {
        sprintf_s(line, "Process Mem: %uKB Working Set: %uKB\n", (unsigned)(memory.PagefileUsage >> 10), (unsigned)(memory.WorkingSetSize >> 10));
        strcat_s(s_netStatsDisplay, line);
    }
    // rates and raknet counters come from the netcode
    static char net[16384];
    NetGetStatisticsString(net, sizeof(net));
    strncat_s(s_netStatsDisplay, net, _TRUNCATE);
    DrawStatsBox("Client Network Stats", s_netStatsDisplay);
}

CSvrNetStats::CSvrNetStats() : m_bVisible(FALSE) {}

// sa-mp's CSrvNetStats::Draw draws nothing, f10 only hides the hud
void CSvrNetStats::Draw()
{
}
