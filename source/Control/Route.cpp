#include "Route.h"

#include "../Core/Camera.h"
#include "../Core/Pools.h"
#include "../Vehicles/handlingMgr.h"

void* CPointRoute::operator new(size_t nSize)
{
    return CPools::GetPointRoutePool().New();
}

void CPointRoute::operator delete(void* pVoid)
{
    CPools::GetPointRoutePool().Delete((CPointRoute*)pVoid);
}
