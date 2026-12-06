#include "label.h"

#include "../Core/Camera.h"
#include "../Core/World.h"
#include "../Maths/Vector.h"
#include "../platform/wintypes.h"
#include "DXUT/fontrender.h"
#include "DXUT/guibase.h"

CLabel* pLabel;

CLabel::CLabel() {}

CLabel::~CLabel() {}

bool CLabel::HasLineOfSight(float x, float y, float z)
{
    CVector target(x, y, z);
    return CWorld::GetIsLineOfSightClear(TheCamera.GetPosition(), target, true, false, false, true, false, false, false);
}

void CLabel::Begin() {}

void CLabel::End() {}

void CLabel::Draw(const CVector* position, const char* text, uint32 color, bool shadow, bool testLOS)
{
    if (testLOS && !HasLineOfSight(position->x, position->y, position->z))
        return;
    rw::V3d world = {position->x, position->y, position->z};
    float sx, sy;
    if (!GuiWorldToScreen(world, &sx, &sy))
        return;
    int x = (int)sx, y = (int)sy;
    RECT rect = {x, y, x + 1, y + 1};
    pDefaultFont->DrawLittleText(text, rect, DT_NOCLIP | DT_CENTER, color, shadow);
}
