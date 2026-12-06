#include "WeaponModelInfo.h"

#include "../RwStuff/VisibilityPlugins.h"
#include "../RwStuff/handy.h"
#include "../Vehicles/Vehicle.h"
#include "../Weapons/WeaponInfo.h"

void CWeaponModelInfo::Init()
{
    CClumpModelInfo::Init();
    m_weaponInfo = WEAPONTYPE_UNARMED;
}

void CWeaponModelInfo::SetClump(rw::Clump* pClump)
{
    CClumpModelInfo::SetClump(pClump);
    FORLIST(lnk, pClump->atomics) if (!SetAtomicRendererCB(rw::Atomic::fromClump(lnk), (void*)CVisibilityPlugins::RenderWeaponCB)) break;

    rw::Frame* pFlashFrame = GetFrameFromName(pClump, "gunflash");
    if (pFlashFrame)
    {
        rw::Atomic* pFlashAtomic = (rw::Atomic*)GetFirstObject(pFlashFrame);
        if (pFlashAtomic)
        {
            CVehicle::SetComponentAtomicAlpha(pFlashAtomic, 0);
            pFlashAtomic->setFlags(0);

            rw::Geometry* pGeom = pFlashAtomic->geometry;
            rw::Material* pMat = pGeom->matList.materials[0];
            pMat->surfaceProps.ambient = WEAPON_FLASH_AMBIENT;
        }
    }
}
