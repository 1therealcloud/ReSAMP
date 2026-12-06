#include "PlayerSkin.h"

#include "../Core/Debug.h"
#include "../Core/Timer.h"
#include "../RwStuff/TxdStore.h"
#include "../RwStuff/lights.h"
#include "../RwStuff/setup.h"

#include <rpworld.h>
#include <rtbmp.h>

#include <stdio.h>
#include <string.h>
// the original's file works out Camera.h's constants at startup (854710, #383)
#include "../Core/Camera.h"

// never set in this build either
static RpClump* gpPlayerClump;

// after gpPlayerClump: the precompiled header lays a file's .bss out in reverse definition order, and the original
// has m_txdSlot first (c3f03c, docs/decompiling.md's "The order of a file's .bss")
uint32 CPlayerSkin::m_txdSlot;

void CPlayerSkin::Initialise()
{
    m_txdSlot = CTxdStore::AddTxdSlot("skin");
    CTxdStore::Create(m_txdSlot);
    CTxdStore::AddRef(m_txdSlot);
}

void CPlayerSkin::Shutdown()
{
    CTxdStore::RemoveTxdSlot(m_txdSlot);
}

RwTexture* CPlayerSkin::GetSkinTexture(const char* pName)
{
    RwTexture* pTexture;
    RwImage* pImage;
    RwRaster* pRaster;
    RwTexture* pSkin;
    int32 width, height, depth, flags;

    CTxdStore::PushCurrentTxd();
    CTxdStore::SetCurrentTxd(m_txdSlot);
    pTexture = RwTextureRead(pName, NULL);
    CTxdStore::PopCurrentTxd();

    if (pTexture == NULL)
    {
        if (!strcmp(pName, "$$\"\"") || pName[0] == '\0')
            sprintf(gString, "models\\generic\\player.bmp", pName);
        else
            sprintf(gString, "skins\\%s.bmp", pName);

        pImage = RtBMPImageRead(gString);
        if (pImage != NULL)
        {
            RwImageFindRasterFormat(pImage, rwRASTERTYPETEXTURE, &width, &height, &depth, &flags);
            pRaster = RwRasterCreate(width, height, depth, flags);
            RwRasterSetFromImage(pRaster, pImage);
            pSkin = RwTextureCreate(pRaster);
            RwTextureSetName(pSkin, pName);
            RwTextureSetFilterMode(pSkin, rwFILTERLINEAR);
            RwTexDictionaryAddTexture(CTxdStore::GetTxd(m_txdSlot), pSkin);
            RwImageDestroy(pImage);

            return pSkin;
        }
    }

    return pTexture;
}
