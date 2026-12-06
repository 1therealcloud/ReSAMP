// small helpers for what librw lacks next to the rw 3.x sdk. Included from stdafx.h, after rw.h
#pragma once

#include "../Core/dma.h"

#ifndef TRUE
#define TRUE 1
#endif
#ifndef FALSE
#define FALSE 0
#endif

// rw's RwV3dNormalize: normalises in into out and returns the old length, leaving out zero for a zero vector
inline float V3dNormalize(rw::V3d* out, const rw::V3d* in)
{
    const float length = sqrtf(in->x * in->x + in->y * in->y + in->z * in->z);
    if (length > 0.0f)
    {
        const float recip = 1.0f / length;
        out->x = in->x * recip;
        out->y = in->y * recip;
        out->z = in->z * recip;
    }
    else
    {
        out->x = out->y = out->z = 0.0f;
    }
    return length;
}

// rw's RwStreamOpen(rwSTREAMFILENAME, rwSTREAMREAD, path): NULL when the file can't be opened
inline rw::Stream* StreamOpenFileRead(const char* path)
{
    rw::StreamFile* pStream = new rw::StreamFile;
    if (!pStream->open(path, "rb"))
    {
        delete pStream;
        return NULL;
    }
    return pStream;
}

// rw's RwStreamClose for a stream from StreamOpenFileRead
inline void StreamClose(rw::Stream* pStream)
{
    delete pStream;
}

// rw's RwFrameOrthoNormalize: keeps at's direction, makes right and up square to it and unit length
inline void FrameOrthoNormalize(rw::Frame* pFrame)
{
    rw::Matrix* pMatrix = &pFrame->matrix;
    pMatrix->at = rw::normalize(pMatrix->at);
    pMatrix->right = rw::normalize(rw::cross(pMatrix->up, pMatrix->at));
    pMatrix->up = rw::cross(pMatrix->at, pMatrix->right);
    pMatrix->flags = (pMatrix->flags & ~rw::Matrix::TYPEMASK) | rw::Matrix::TYPEORTHONORMAL;
    pFrame->updateObjects();
}

// rw's RtQuatQueryRotate: the unit axis and the angle (degrees) of a quaternion's rotation
inline void QuatQueryRotate(const rw::Quat* pQuat, rw::V3d* pAxis, float* pAngle)
{
    const float s = sqrtf(pQuat->x * pQuat->x + pQuat->y * pQuat->y + pQuat->z * pQuat->z);
    if (s > 0.0f)
    {
        pAxis->x = pQuat->x / s;
        pAxis->y = pQuat->y / s;
        pAxis->z = pQuat->z / s;
    }
    else
    {
        pAxis->x = pAxis->y = pAxis->z = 0.0f;
    }
    *pAngle = 2.0f * atan2f(s, pQuat->w) * (180.0f / (float)M_PI);
}

// a colour packed the way librw's FOGCOLOR render state takes it (rw 3.x's RWRGBALONG packs argb)
inline uint32 RWRGBALONG(uint8 r, uint8 g, uint8 b, uint8 a)
{
    return (uint32)r | ((uint32)g << 8) | ((uint32)b << 16) | ((uint32)a << 24);
}

// a 32-bit (C8888) copy of a raster, for the game's code that edits pixels at 4 bytes each: the pc txds' rasters
// can come out of the gl3 conversion compressed, palettized or 24-bit
inline rw::Raster* RasterCopyAs8888(rw::Raster* pSrc)
{
    rw::Image* pImage = pSrc->toImage();
    pImage->unpalettize();
    pImage->convertTo32();
    rw::Raster* pDest = rw::Raster::create(pImage->width, pImage->height, 32, rw::Raster::C8888 | rw::Raster::TEXTURE);
    pDest->setFromImage(pImage);
    pImage->destroy();
    return pDest;
}

// replaces a texture's raster with its 32-bit copy
inline void TextureMake8888(rw::Texture* pTexture)
{
    rw::Raster* pRaster = pTexture->raster;
    pTexture->raster = RasterCopyAs8888(pRaster);
    pRaster->destroy();
}

// RpGeometryTriangleSetMaterial's index: the material joins the geometry's list the first time it's used
inline rw::uint16 GeometryMaterialIndex(rw::Geometry* pGeometry, rw::Material* pMaterial)
{
    int32 index = pGeometry->matList.findIndex(pMaterial);
    if (index < 0)
        index = pGeometry->matList.appendMaterial(pMaterial);
    return (rw::uint16)index;
}
