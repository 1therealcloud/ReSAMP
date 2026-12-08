// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Maths/Vector.h"
#include "../Task/TaskAnims.h"
#include "pathfind.h"

#include <stddef.h>

class CPointRoute
{
    // the DWARF's anonymous enum in the class (Route.h line 34)
    enum
    {
        MAX_NUM_ROUTE_ELEMENTS = 8
    };

    int m_iRouteSize;
    CVector m_routePoints[MAX_NUM_ROUTE_ELEMENTS];

public:
    CPointRoute() : m_iRouteSize(0) {}
    CPointRoute(const CPointRoute& src)
    {
        From(src);
    }
    // not in Android's header: PC has a scalar deleting destructor for it (63cf70), and each delete tests for NULL first
    ~CPointRoute() {}
    CPointRoute& operator=(const CPointRoute& src)
    {
        From(src);
        return *this;
    }
    // the body is a guess from the code its users left: only the used points are copied
    void From(const CPointRoute& src)
    {
        m_iRouteSize = src.m_iRouteSize;
        int i;
        for (i = 0; i < m_iRouteSize; i++)
            m_routePoints[i] = src.m_routePoints[i];
    }
    static void* operator new(size_t nSize);
    static void operator delete(void* pVoid);
    bool operator==(const CPointRoute& src) const
    {
        if (m_iRouteSize != src.m_iRouteSize)
            return false;
        for (int i = 0; i < m_iRouteSize; i++)
        {
            if (m_routePoints[i] != src.m_routePoints[i])
                return false;
        }
        return true;
    }
    bool operator!=(const CPointRoute& src) const
    {
        return !(*this == src);
    }
    void Clear()
    {
        m_iRouteSize = 0;
    }
    bool Add(const CVector& routeElement)
    {
        if (m_iRouteSize < MAX_NUM_ROUTE_ELEMENTS)
        {
            m_routePoints[m_iRouteSize] = routeElement;
            m_iRouteSize++;
            return true;
        }
        return false;
    }
    // libGTASA's DWARF declares this (Route.h:93); no libGTASA unit defines it
    bool Insert(int, const CVector&);
    const CVector& Get(const int i) const
    {
        return m_routePoints[i];
    }
    int GetSize() const
    {
        return m_iRouteSize;
    }
    // libGTASA's DWARF declares this (Route.h:128); no libGTASA unit defines it
    void SetSize(const int);
    void Reverse()
    {
        int i0 = 0;
        int i1 = m_iRouteSize - 1;
        while (i0 < i1)
        {
            CVector a = m_routePoints[i0];
            m_routePoints[i0] = m_routePoints[i1];
            m_routePoints[i1] = a;
            i0++;
            i1--;
        }
    }
    void Remove(const int index)
    {
        int i;
        for (i = index; i < m_iRouteSize - 1; i++)
            m_routePoints[i] = m_routePoints[i + 1];
        m_iRouteSize--;
    }
};
