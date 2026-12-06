#include "PlayerSkin.h"

#include "../Core/Debug.h"
#include "../Core/Timer.h"
#include "../RwStuff/TxdStore.h"
#include "../RwStuff/lights.h"
#include "../RwStuff/setup.h"


#include <stdio.h>
#include <string.h>
// the original's file works out Camera.h's constants at startup (854710, #383)
#include "../Core/Camera.h"

// never set in this build either
static rw::Clump* gpPlayerClump;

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

rw::Texture* CPlayerSkin::GetSkinTexture(const char* pName)
{
    rw::Texture* pTexture;
    rw::Image* pImage;
    rw::Raster* pRaster;
    rw::Texture* pSkin;
    int32 width, height, depth, flags;

    CTxdStore::PushCurrentTxd();
    CTxdStore::SetCurrentTxd(m_txdSlot);
    pTexture = rw::Texture::read(pName, NULL);
    CTxdStore::PopCurrentTxd();

    if (pTexture == NULL)
    {
        if (!strcmp(pName, "$$\"\"") || pName[0] == '\0')
            sprintf(gString, "models\\generic\\player.bmp", pName);
        else
            sprintf(gString, "skins\\%s.bmp", pName);

        pImage = rw::readBMP(gString);
        if (pImage != NULL)
        {
            rw::Raster::imageFindRasterFormat(pImage, rw::Raster::TEXTURE, &width, &height, &depth, &flags);
            pRaster = rw::Raster::create(width, height, depth, flags);
            pRaster->setFromImage(pImage);
            pSkin = rw::Texture::create(pRaster);
            strncpy(pSkin->name, pName, sizeof(pSkin->name));
            pSkin->setFilter(rw::Texture::LINEAR);
            // rw's RwTexDictionaryAddTexture adds at the head (librw's add appends)
            CTxdStore::GetTxd(m_txdSlot)->addFront(pSkin);
            pImage->destroy();

            return pSkin;
        }
    }

    return pTexture;
}
