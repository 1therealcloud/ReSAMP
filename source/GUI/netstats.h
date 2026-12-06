#pragma once

#include <windows.h>

class CNetStats
{
public:
    bool m_bVisible;

    CNetStats();
    void Draw();
};

// sa-mp's server stats window (f10), which draws nothing
class CSvrNetStats
{
public:
    bool m_bVisible;

    CSvrNetStats();
    void Draw();
};

extern CNetStats* pNetStats;
extern CSvrNetStats* pSvrNetStats;
