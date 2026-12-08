#include "label.h"

#include "../Core/Camera.h"
#include "../Core/World.h"
#include "../Maths/Vector.h"
#include "../platform/wintypes.h"
#include "DXUT/fontrender.h"
#include "DXUT/guibase.h"

CLabel* pLabel;

void CLabel::Draw(const CVector* position, const char* text, uint32 color, bool shadow, bool testLOS)
{
    if (testLOS && !CWorld::GetIsLineOfSightClear(TheCamera.GetPosition(), *position, true, false, false, true, false, false, false))
        return;
    rw::V3d world = {position->x, position->y, position->z};
    float sx, sy;
    if (!GuiWorldToScreen(world, &sx, &sy))
        return;
    int x = (int)sx, y = (int)sy;
    RECT rect = {x, y, x + 1, y + 1};
    pDefaultFont->DrawLittleText(text, rect, DT_NOCLIP | DT_CENTER, color, shadow);
}
