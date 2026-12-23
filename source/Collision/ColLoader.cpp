#include "ColLoader.h"

#include "../Core/FileMgr.h"
#include "../Core/KeyGen.h"
#include "../ModLoader/ModStreaming.h"
#include "../ModelInfo/AtomicModelInfo.h"
#include "../ModelInfo/ModelInfo.h"
#include "../Pipes/PC_PlantsMgr.h"
#include "../RwStuff/MemoryMgr.h"
#include "ColModel.h"
#include "ColStore.h"
#include "ColTriangle.h"

#include <stdio.h>
#include <string.h>

typedef struct
{
    char tag[4];
    int32 size;
} ColTag;

// iCollType below: the version of a collision file's record, from its tag
enum
{
    COLLTYPE1,
    COLLTYPE2,
    COLLTYPE3,
    COLLTYPE4,
};

bool CColLoader::LoadCollisionFile(uint8* pBuffer, uint32 size, uint8 level)
{
    ColTag tag;
    CBaseModelInfo* pModel = NULL;
    char colModelName[24];
    int32 index;
    int32 iCollType;

    while (size > 8)
    {
        memcpy(&tag, pBuffer, sizeof(ColTag));
        pBuffer += sizeof(ColTag);
        size -= sizeof(ColTag);

        // a broken record ends the file
        if (tag.size < 24 || (uint32)tag.size > size)
            return true;

        switch (*(uint32*)tag.tag)
        {
            case 0x4c4c4f43: // "COLL"
                iCollType = COLLTYPE1;
                break;
            case 0x324c4f43: // "COL2"
                iCollType = COLLTYPE2;
                break;
            case 0x334c4f43: // "COL3"
                iCollType = COLLTYPE3;
                break;
            case 0x344c4f43: // "COL4"
                iCollType = COLLTYPE4;
                break;
            default:
                return true;
        }

        // after the tag: the model's name (22 bytes) and its index (a uint16), 24 bytes the tag's size counts
        memcpy(colModelName, pBuffer, 22);
        pBuffer += 22;
        index = *(uint16*)pBuffer;
        pBuffer += 2;
        size -= 24;

        if (index < NUM_MODEL_INFOS)
            pModel = CModelInfo::GetModelInfo(index);

        if (pModel == NULL || pModel->GetHashKey() != CKeyGen::GetUppercaseKey(colModelName))
            pModel = CModelInfo::GetModelInfo(colModelName, CColStore::GetFirstModel(level), CColStore::GetLastModel(level));

        if (pModel)
        {
            if (pModel->DoesItOwnTheColModel())
            {
                CColModel* pColModel;
                if (!pModel->HasColModel())
                {
                    pColModel = new CColModel;
                    pModel->SetColModel(pColModel, true);
                }
                else
                    pColModel = &pModel->GetColModel();

                switch (iCollType)
                {
                    case COLLTYPE1:
                        LoadCollisionModel(pBuffer, *pColModel, colModelName);
                        break;
                    case COLLTYPE2:
                        LoadCollisionModelVer2(pBuffer, tag.size - 24, *pColModel, colModelName);
                        break;
                    case COLLTYPE3:
                        LoadCollisionModelVer3(pBuffer, tag.size - 24, *pColModel, colModelName);
                        break;
                    case COLLTYPE4:
                        LoadCollisionModelVer4(pBuffer, tag.size - 24, *pColModel, colModelName);
                        break;
                }

                pColModel->SetLevel(level);

                if (pModel->GetModelType() == MI_TYPE_ATOMIC)
                    CPlantMgr::SetPlantFriendlyFlagInAtomicMI((CAtomicModelInfo*)pModel);
            }
        }

        pBuffer += tag.size - 24;
        size -= tag.size - 24;
    }

    return true;
}

static uint32 GetNumOfShadTriangleVerts(const CCollisionData& cCol)
{
    uint32 nCompressedEntries = 0;

    if (cCol.m_nNoOfShadTriangles != 0)
    {
        for (int32 i = 0; i < cCol.m_nNoOfShadTriangles; i++)
        {
            if (cCol.m_pShadTriangleArray[i].m_nIndex1 > nCompressedEntries)
                nCompressedEntries = cCol.m_pShadTriangleArray[i].m_nIndex1;
            if (cCol.m_pShadTriangleArray[i].m_nIndex2 > nCompressedEntries)
                nCompressedEntries = cCol.m_pShadTriangleArray[i].m_nIndex2;
            if (cCol.m_pShadTriangleArray[i].m_nIndex3 > nCompressedEntries)
                nCompressedEntries = cCol.m_pShadTriangleArray[i].m_nIndex3;
        }
        nCompressedEntries++;
    }

    return nCompressedEntries;
}

// a pointer in a col file's model structure (CColModelFile): a 32-bit offset from the record's start, read as the
// 32-bit value it is on every platform
#define COLFILE_PTR(T) uint32

void CColLoader::LoadCollisionModelVer4(uint8* pData, uint32 size, CColModel& colModel, const char* pColModelName)
{
    struct CColModelFile
    {
        CBoundingBox m_box;
        int16 m_nNoOfSpheres;
        int16 m_nNoOfBoxes;
        int16 m_nNoOfTriangles;
        int8 m_nNoOfLines;
        uint8 m_level;
        uint8 m_useDisksNotLines : 1;
        uint8 m_hasCollisionVolumes : 1;
        uint8 m_useSingleAlloc : 1;
        uint8 m_useColModelSections : 1;
        uint8 m_hasShadowTris : 1;
        COLFILE_PTR(CColSphere) m_pSphereArray;
        COLFILE_PTR(CColBox) m_pBoxArray;
        COLFILE_PTR(CColLine) m_pLineArray;
        COLFILE_PTR(CollisionVector) m_pTriCompressedVectorArray;
        COLFILE_PTR(CColTriangle) m_pTriangleArray;
        COLFILE_PTR(CColTrianglePlane) m_pTrianglePlaneArray;
        int32 m_nNoOfShadTriangles;
        COLFILE_PTR(CollisionVector) m_pTriCompressedShadVectorArray;
        COLFILE_PTR(CColTriangle) m_pShadTriangleArray;
        COLFILE_PTR(uint16) m_pShadEdges;
        CColModelFile() {}
    };

    static_assert(sizeof(CColModelFile) == 92, "PC's col files have 92-byte models");
    CColModelFile colModelFile;
    u_native ptrOffset;

    memcpy(&colModelFile, pData, sizeof(CColModelFile));

    pData += sizeof(CColModelFile);
    size -= sizeof(CColModelFile);

    colModel.GetBoundSphere() = colModelFile.m_box.GetBoundSphere();
    colModel.GetBoundBox() = colModelFile.m_box.GetBoundBox();
    colModel.m_hasCollisionVolumes = colModelFile.m_hasCollisionVolumes;

    if (size == 0)
        return;

    uint8* pAllocedData = (uint8*)CMemoryMgr::Malloc(size + sizeof(CCollisionData), 0);
    colModel.m_pColData = (CCollisionData*)pAllocedData;
    // the file's pointers are offsets from the record's size field, 28 bytes before CColModelFile: the size, the
    // model's name and its index
    ptrOffset = (u_native)pAllocedData + sizeof(CCollisionData) - sizeof(CColModelFile) - 28;

    memcpy(pAllocedData + sizeof(CCollisionData), pData, size);

    colModel.m_pColData->m_nNoOfSpheres = colModelFile.m_nNoOfSpheres;
    colModel.m_pColData->m_nNoOfBoxes = colModelFile.m_nNoOfBoxes;
    colModel.m_pColData->m_nNoOfLines = colModelFile.m_nNoOfLines;
    colModel.m_pColData->m_nNoOfTriangles = colModelFile.m_nNoOfTriangles;
    colModel.m_pColData->m_useDisksNotLines = false;
    colModel.m_pColData->m_useColModelSections = colModelFile.m_useColModelSections;
    colModel.m_pColData->m_nNoOfShadTriangles = colModelFile.m_nNoOfShadTriangles;

    if (colModelFile.m_pSphereArray)
        colModel.m_pColData->m_pSphereArray = (CColSphere*)((u_native)colModelFile.m_pSphereArray + ptrOffset);
    else
        colModel.m_pColData->m_pSphereArray = NULL;

    if (colModelFile.m_pBoxArray)
        colModel.m_pColData->m_pBoxArray = (CColBox*)((u_native)colModelFile.m_pBoxArray + ptrOffset);
    else
        colModel.m_pColData->m_pBoxArray = NULL;

    if (colModelFile.m_pLineArray)
        colModel.m_pColData->m_pLineArray = (CColLine*)((u_native)colModelFile.m_pLineArray + ptrOffset);
    else
        colModel.m_pColData->m_pLineArray = NULL;

    if (colModelFile.m_pTriCompressedVectorArray)
        colModel.m_pColData->m_pTriCompressedVectorArray = (CollisionVector*)((u_native)colModelFile.m_pTriCompressedVectorArray + ptrOffset);
    else
        colModel.m_pColData->m_pTriCompressedVectorArray = NULL;

    if (colModelFile.m_pTriangleArray)
        colModel.m_pColData->m_pTriangleArray = (CColTriangle*)((u_native)colModelFile.m_pTriangleArray + ptrOffset);
    else
        colModel.m_pColData->m_pTriangleArray = NULL;

    if (colModelFile.m_pTriCompressedShadVectorArray)
        colModel.m_pColData->m_pTriCompressedShadVectorArray = (CollisionVector*)((u_native)colModelFile.m_pTriCompressedShadVectorArray + ptrOffset);
    else
        colModel.m_pColData->m_pTriCompressedShadVectorArray = NULL;

    if (colModelFile.m_pShadTriangleArray)
        colModel.m_pColData->m_pShadTriangleArray = (CColTriangle*)((u_native)colModelFile.m_pShadTriangleArray + ptrOffset);
    else
        colModel.m_pColData->m_pShadTriangleArray = NULL;

    if (colModelFile.m_pShadTriangleArray && colModelFile.m_pTriCompressedShadVectorArray && colModelFile.m_nNoOfShadTriangles > 0)
        colModel.m_pColData->m_hasShadowTris = true;
    else
        colModel.m_pColData->m_hasShadowTris = false;

    if (colModel.m_pColData->m_hasShadowTris)
        colModel.m_pColData->m_nNoOfShadTriangleVerts = GetNumOfShadTriangleVerts(*colModel.m_pColData);
    else
        colModel.m_pColData->m_nNoOfShadTriangleVerts = 0;

    colModel.m_pColData->m_pTrianglePlaneArray = NULL;

    colModel.m_useSingleAlloc = true;
}

void CColLoader::LoadCollisionModelVer3(uint8* pData, uint32 size, CColModel& colModel, const char* pColModelName)
{
    struct CColModelFile
    {
        CBoundingBox m_box;
        int16 m_nNoOfSpheres;
        int16 m_nNoOfBoxes;
        int16 m_nNoOfTriangles;
        int8 m_nNoOfLines;
        uint8 m_level;
        uint8 m_useDisksNotLines : 1;
        uint8 m_hasCollisionVolumes : 1;
        uint8 m_useSingleAlloc : 1;
        uint8 m_useColModelSections : 1;
        uint8 m_hasShadowTris : 1;
        COLFILE_PTR(CColSphere) m_pSphereArray;
        COLFILE_PTR(CColBox) m_pBoxArray;
        COLFILE_PTR(CColLine) m_pLineArray;
        COLFILE_PTR(CollisionVector) m_pTriCompressedVectorArray;
        COLFILE_PTR(CColTriangle) m_pTriangleArray;
        COLFILE_PTR(CColTrianglePlane) m_pTrianglePlaneArray;
        int32 m_nNoOfShadTriangles;
        COLFILE_PTR(CollisionVector) m_pTriCompressedShadVectorArray;
        COLFILE_PTR(CColTriangle) m_pShadTriangleArray;
        CColModelFile() {}
    };

    static_assert(sizeof(CColModelFile) == 88, "PC's col files have 88-byte models");
    CColModelFile colModelFile;
    u_native ptrOffset;

    memcpy(&colModelFile, pData, sizeof(CColModelFile));

    pData += sizeof(CColModelFile);
    size -= sizeof(CColModelFile);

    colModel.GetBoundSphere() = colModelFile.m_box.GetBoundSphere();
    colModel.GetBoundBox() = colModelFile.m_box.GetBoundBox();
    colModel.m_hasCollisionVolumes = colModelFile.m_hasCollisionVolumes;

    if (size == 0)
        return;

    uint8* pAllocedData = (uint8*)CMemoryMgr::Malloc(size + sizeof(CCollisionData), 0);
    colModel.m_pColData = (CCollisionData*)pAllocedData;
    ptrOffset = (u_native)pAllocedData + sizeof(CCollisionData) - sizeof(CColModelFile) - 28;

    memcpy(pAllocedData + sizeof(CCollisionData), pData, size);

    colModel.m_pColData->m_nNoOfSpheres = colModelFile.m_nNoOfSpheres;
    colModel.m_pColData->m_nNoOfBoxes = colModelFile.m_nNoOfBoxes;
    colModel.m_pColData->m_nNoOfLines = colModelFile.m_nNoOfLines;
    colModel.m_pColData->m_nNoOfTriangles = colModelFile.m_nNoOfTriangles;
    colModel.m_pColData->m_useDisksNotLines = false;
    colModel.m_pColData->m_useColModelSections = colModelFile.m_useColModelSections;
    colModel.m_pColData->m_nNoOfShadTriangles = colModelFile.m_nNoOfShadTriangles;

    if (colModelFile.m_pSphereArray)
        colModel.m_pColData->m_pSphereArray = (CColSphere*)((u_native)colModelFile.m_pSphereArray + ptrOffset);
    else
        colModel.m_pColData->m_pSphereArray = NULL;

    if (colModelFile.m_pBoxArray)
        colModel.m_pColData->m_pBoxArray = (CColBox*)((u_native)colModelFile.m_pBoxArray + ptrOffset);
    else
        colModel.m_pColData->m_pBoxArray = NULL;

    if (colModelFile.m_pLineArray)
        colModel.m_pColData->m_pLineArray = (CColLine*)((u_native)colModelFile.m_pLineArray + ptrOffset);
    else
        colModel.m_pColData->m_pLineArray = NULL;

    if (colModelFile.m_pTriCompressedVectorArray)
        colModel.m_pColData->m_pTriCompressedVectorArray = (CollisionVector*)((u_native)colModelFile.m_pTriCompressedVectorArray + ptrOffset);
    else
        colModel.m_pColData->m_pTriCompressedVectorArray = NULL;

    if (colModelFile.m_pTriangleArray)
        colModel.m_pColData->m_pTriangleArray = (CColTriangle*)((u_native)colModelFile.m_pTriangleArray + ptrOffset);
    else
        colModel.m_pColData->m_pTriangleArray = NULL;

    if (colModelFile.m_pTriCompressedShadVectorArray)
        colModel.m_pColData->m_pTriCompressedShadVectorArray = (CollisionVector*)((u_native)colModelFile.m_pTriCompressedShadVectorArray + ptrOffset);
    else
        colModel.m_pColData->m_pTriCompressedShadVectorArray = NULL;

    if (colModelFile.m_pShadTriangleArray)
        colModel.m_pColData->m_pShadTriangleArray = (CColTriangle*)((u_native)colModelFile.m_pShadTriangleArray + ptrOffset);
    else
        colModel.m_pColData->m_pShadTriangleArray = NULL;

    if (colModelFile.m_pShadTriangleArray && colModelFile.m_pTriCompressedShadVectorArray && colModelFile.m_nNoOfShadTriangles > 0)
        colModel.m_pColData->m_hasShadowTris = true;
    else
        colModel.m_pColData->m_hasShadowTris = false;

    if (colModel.m_pColData->m_hasShadowTris)
        colModel.m_pColData->m_nNoOfShadTriangleVerts = GetNumOfShadTriangleVerts(*colModel.m_pColData);
    else
        colModel.m_pColData->m_nNoOfShadTriangleVerts = 0;

    colModel.m_pColData->m_pTrianglePlaneArray = NULL;

    colModel.m_useSingleAlloc = true;
}

void CColLoader::LoadCollisionModelVer2(uint8* pData, uint32 size, CColModel& colModel, const char* pColModelName)
{
    struct CColModelFile
    {
        CBoundingBox m_box;
        int16 m_nNoOfSpheres;
        int16 m_nNoOfBoxes;
        int16 m_nNoOfTriangles;
        int8 m_nNoOfLines;
        uint8 m_level;
        uint8 m_useDisksNotLines : 1;
        uint8 m_hasCollisionVolumes : 1;
        uint8 m_useSingleAlloc : 1;
        uint8 m_useColModelSections : 1;
        COLFILE_PTR(CColSphere) m_pSphereArray;
        COLFILE_PTR(CColBox) m_pBoxArray;
        COLFILE_PTR(CColLine) m_pLineArray;
        COLFILE_PTR(CollisionVector) m_pTriCompressedVectorArray;
        COLFILE_PTR(CColTriangle) m_pTriangleArray;
        COLFILE_PTR(CColTrianglePlane) m_pTrianglePlaneArray;
        CColModelFile() {}
    };

    static_assert(sizeof(CColModelFile) == 76, "PC's col files have 76-byte models");
    CColModelFile colModelFile;
    u_native ptrOffset;

    memcpy(&colModelFile, pData, sizeof(CColModelFile));

    pData += sizeof(CColModelFile);
    size -= sizeof(CColModelFile);

    colModel.GetBoundSphere() = colModelFile.m_box.GetBoundSphere();
    colModel.GetBoundBox() = colModelFile.m_box.GetBoundBox();
    colModel.m_hasCollisionVolumes = colModelFile.m_hasCollisionVolumes;

    if (size == 0)
        return;

    uint8* pAllocedData = (uint8*)CMemoryMgr::Malloc(size + sizeof(CCollisionData), 0);
    colModel.m_pColData = (CCollisionData*)pAllocedData;
    ptrOffset = (u_native)pAllocedData + sizeof(CCollisionData) - sizeof(CColModelFile) - 28;

    memcpy(pAllocedData + sizeof(CCollisionData), pData, size);

    colModel.m_pColData->m_nNoOfSpheres = colModelFile.m_nNoOfSpheres;
    colModel.m_pColData->m_nNoOfBoxes = colModelFile.m_nNoOfBoxes;
    colModel.m_pColData->m_nNoOfLines = colModelFile.m_nNoOfLines;
    colModel.m_pColData->m_nNoOfTriangles = colModelFile.m_nNoOfTriangles;
    colModel.m_pColData->m_useDisksNotLines = false;
    colModel.m_pColData->m_hasShadowTris = false;
    colModel.m_pColData->m_useColModelSections = colModelFile.m_useColModelSections;

    if (colModelFile.m_pSphereArray)
        colModel.m_pColData->m_pSphereArray = (CColSphere*)((u_native)colModelFile.m_pSphereArray + ptrOffset);
    else
        colModel.m_pColData->m_pSphereArray = NULL;

    if (colModelFile.m_pBoxArray)
        colModel.m_pColData->m_pBoxArray = (CColBox*)((u_native)colModelFile.m_pBoxArray + ptrOffset);
    else
        colModel.m_pColData->m_pBoxArray = NULL;

    if (colModelFile.m_pLineArray)
        colModel.m_pColData->m_pLineArray = (CColLine*)((u_native)colModelFile.m_pLineArray + ptrOffset);
    else
        colModel.m_pColData->m_pLineArray = NULL;

    if (colModelFile.m_pTriCompressedVectorArray)
        colModel.m_pColData->m_pTriCompressedVectorArray = (CollisionVector*)((u_native)colModelFile.m_pTriCompressedVectorArray + ptrOffset);
    else
        colModel.m_pColData->m_pTriCompressedVectorArray = NULL;

    if (colModelFile.m_pTriangleArray)
        colModel.m_pColData->m_pTriangleArray = (CColTriangle*)((u_native)colModelFile.m_pTriangleArray + ptrOffset);
    else
        colModel.m_pColData->m_pTriangleArray = NULL;

    colModel.m_pColData->m_pTrianglePlaneArray = NULL;

    colModel.m_pColData->m_hasShadowTris = false;
    colModel.m_pColData->m_pTriCompressedShadVectorArray = NULL;
    colModel.m_pColData->m_pShadTriangleArray = NULL;

    colModel.m_pColData->m_nNoOfShadTriangleVerts = 0;

    colModel.m_useSingleAlloc = true;
}

void CColLoader::LoadCollisionModel(uint8* p, CColModel& colModel, const char* pColModelName)
{
    // the file's sphere, box and triangle records
    typedef struct
    {
        float radius;
        CVector centre;
        uint8 surfaceType;
        uint8 pieceType;
        uint8 audioType;
        uint8 lighting;
    } FileColSphere;

    typedef struct
    {
        CVector min;
        CVector max;
        uint8 surfaceType;
        uint8 pieceType;
        uint8 audioType;
        uint8 lighting;
    } FileColBox;

    typedef struct
    {
        int32 indices[3];
        uint8 surfaceType;
        uint8 pieceType;
        uint8 audioType;
        uint8 lighting;
    } FileColTriangle;

    int32 i;
    int32 index;

    // as in LoadBoundingBox
    colModel.GetBoundSphere().m_fRadius = *(float*)p;
    p += sizeof(float);
    colModel.GetBoundSphere().m_vecCentre = *(CVector*)p;
    p += sizeof(CVector);
    colModel.GetBoundBox().m_vecMin = *(CVector*)p;
    p += sizeof(CVector);
    colModel.GetBoundBox().m_vecMax = *(CVector*)p;
    p += sizeof(CVector);

    CCollisionData* pColData = new CCollisionData;
    colModel.m_pColData = pColData;

    pColData->m_nNoOfSpheres = *(int32*)p;
    p += sizeof(int32);
    if (pColData->m_nNoOfSpheres > 0)
    {
        pColData->m_pSphereArray = (CColSphere*)CMemoryMgr::Malloc(pColData->m_nNoOfSpheres * sizeof(CColSphere), 0);

        for (i = 0; i < pColData->m_nNoOfSpheres; i++)
        {
            FileColSphere* pSphere = (FileColSphere*)p;
            pColData->m_pSphereArray[i].Set(pSphere->radius, pSphere->centre, pSphere->surfaceType, pSphere->pieceType, pSphere->lighting);
            p += sizeof(FileColSphere);
        }
    }
    else
    {
        pColData->m_pSphereArray = NULL;
    }

    pColData->m_nNoOfLines = *(int32*)p;
    p += sizeof(int32);
    // the lines (two CVectors each) are skipped: the game keeps none
    if (pColData->m_nNoOfLines > 0)
    {
        for (i = 0; i < pColData->m_nNoOfLines; i++)
            p += 2 * sizeof(CVector);
    }
    else
    {
        pColData->m_pLineArray = NULL;
    }
    pColData->m_nNoOfLines = 0;
    pColData->m_pLineArray = NULL;

    pColData->m_nNoOfBoxes = *(int32*)p;
    p += sizeof(int32);
    if (pColData->m_nNoOfBoxes > 0)
    {
        pColData->m_pBoxArray = (CColBox*)CMemoryMgr::Malloc(pColData->m_nNoOfBoxes * sizeof(CColBox), 0);

        for (i = 0; i < pColData->m_nNoOfBoxes; i++)
        {
            FileColBox* pBox = (FileColBox*)p;
            pColData->m_pBoxArray[i].Set(pBox->min, pBox->max, pBox->surfaceType, pBox->pieceType, pBox->lighting);
            p += sizeof(FileColBox);
        }
    }
    else
    {
        pColData->m_pBoxArray = NULL;
    }

    int32 nNoOfTriangleVectors = *(int32*)p;
    p += sizeof(int32);
    if (nNoOfTriangleVectors > 0)
    {
        pColData->m_pTriCompressedVectorArray = (CollisionVector*)CMemoryMgr::Malloc(nNoOfTriangleVectors * sizeof(CompressedVector), 0);

        for (i = 0; i < nNoOfTriangleVectors; i++)
        {
            CompressTranslationVector(pColData->m_pTriCompressedVectorArray[i], *(CVector*)p);
            p += sizeof(CVector);
        }
    }
    else
    {
        pColData->m_pTriCompressedVectorArray = NULL;
    }

    pColData->m_nNoOfTriangles = *(int32*)p;
    p += sizeof(int32);
    if (pColData->m_nNoOfTriangles > 0)
    {
        pColData->m_pTriangleArray = (CColTriangle*)CMemoryMgr::Malloc(pColData->m_nNoOfTriangles * sizeof(CColTriangle), 0);

        index = 0;
        for (i = 0; i < pColData->m_nNoOfTriangles; i++)
        {
            FileColTriangle* pTri = (FileColTriangle*)p;
            pColData->m_pTriangleArray[index].Set(pTri->indices[0], pTri->indices[1], pTri->indices[2], pTri->surfaceType, pTri->lighting);
            index++;
            p += sizeof(FileColTriangle);
        }
        pColData->m_nNoOfTriangles = index;
    }
    else
    {
        pColData->m_pTriangleArray = NULL;
    }

    pColData->m_hasShadowTris = false;
    pColData->m_pShadTriangleArray = NULL;
    pColData->m_pTriCompressedShadVectorArray = NULL;
    colModel.m_pColData->m_nNoOfShadTriangleVerts = 0;

    if (pColData->m_nNoOfSpheres != 0 || pColData->m_nNoOfBoxes != 0 || pColData->m_nNoOfTriangles != 0)
        colModel.m_hasCollisionVolumes = true;
}

void CColLoader::LoadCollisionFile(const char* pFilename, uint8 level)
{
    static uint8 tempBuffer[32768];
    ColTag tag;
    s_native fileId;
    CBaseModelInfo* pModel;
    char colModelName[24];
    int32 iCollType;
    CColModel* pColModel;

    // mod loader: a mod's file of that name
    fileId = CFileMgr::OpenFile(CModStreaming::FindLevelFile(pFilename), "rb");

    while (CFileMgr::Read(fileId, (char*)&tag, sizeof(ColTag)))
    {
        switch (*(uint32*)tag.tag)
        {
            case 0x4c4c4f43: // "COLL"
                iCollType = COLLTYPE1;
                break;
            case 0x324c4f43: // "COL2"
                iCollType = COLLTYPE2;
                break;
            case 0x334c4f43: // "COL3"
                iCollType = COLLTYPE3;
                break;
            default:
                iCollType = -1;
                break;
        }

        // an unknown or broken record ends the file
        if (iCollType == -1 || tag.size < 24 || tag.size - 24 > (int32)sizeof(tempBuffer))
            break;

        CFileMgr::Read(fileId, colModelName, 24);
        CFileMgr::Read(fileId, (char*)tempBuffer, tag.size - 24);

        pModel = CModelInfo::GetModelInfo(colModelName, NULL);
        if (pModel)
        {
            if (pModel->DoesItOwnTheColModel())
            {
                if (pModel->HasColModel())
                    pColModel = &pModel->GetColModel();
                else
                {
                    pColModel = new CColModel;
                    pModel->SetColModel(pColModel, true);
                }

                switch (iCollType)
                {
                    case COLLTYPE1:
                        LoadCollisionModel(tempBuffer, *pColModel, colModelName);
                        break;
                    case COLLTYPE2:
                        LoadCollisionModelVer2(tempBuffer, tag.size - 24, *pColModel, colModelName);
                        break;
                    case COLLTYPE3:
                        LoadCollisionModelVer3(tempBuffer, tag.size - 24, *pColModel, colModelName);
                        break;
                }

                pColModel->SetLevel(level);
            }
        }
    }

    CFileMgr::CloseFile(fileId);
}

bool CColLoader::LoadCollisionFileFirstTime(uint8* pBuffer, uint32 size, uint8 level)
{
    ColTag tag;
    CBaseModelInfo* pModel = NULL;
    char colModelName[24];
    int32 index;
    int32 iCollType;

    while (size > 8)
    {
        tag = *(ColTag*)pBuffer;
        pBuffer += sizeof(ColTag);
        size -= sizeof(ColTag);

        // a broken record ends the file
        if (tag.size < 24 || (uint32)tag.size > size)
            return true;

        switch (*(uint32*)tag.tag)
        {
            case 0x4c4c4f43: // "COLL"
                iCollType = COLLTYPE1;
                break;
            case 0x324c4f43: // "COL2"
                iCollType = COLLTYPE2;
                break;
            case 0x334c4f43: // "COL3"
                iCollType = COLLTYPE3;
                break;
            default:
                return true;
        }

        memcpy(colModelName, pBuffer, 22);
        pBuffer += 22;
        index = *(uint16*)pBuffer;
        pBuffer += 2;
        size -= 24;

        if (index < NUM_MODEL_INFOS)
            pModel = CModelInfo::GetModelInfo(index);

        if (pModel == NULL || pModel->GetHashKey() != CKeyGen::GetUppercaseKey(colModelName))
            pModel = CModelInfo::GetModelInfo(colModelName, &index);

        if (pModel)
        {
            CColStore::IncludeModelIndex(level, index);

            if (pModel->DoesItOwnTheColModel())
            {
                CColModel* pColModel = new CColModel;

                switch (iCollType)
                {
                    case COLLTYPE1:
                        LoadCollisionModel(pBuffer, *pColModel, colModelName);
                        break;
                    case COLLTYPE2:
                        LoadCollisionModelVer2(pBuffer, tag.size - 24, *pColModel, colModelName);
                        break;
                    case COLLTYPE3:
                        LoadCollisionModelVer3(pBuffer, tag.size - 24, *pColModel, colModelName);
                        break;
                }

                pColModel->SetLevel(level);
                pModel->SetColModel(pColModel, true);
            }
        }

        pBuffer += tag.size - 24;
        size -= tag.size - 24;
    }

    return true;
}
