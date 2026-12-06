#pragma once

#include "dma.h"

class CReference
{
public:
    CReference* pNext;
    void** ppReferenceAddress;
};

class CReferences
{
public:
    static CReference* pEmptyList;
    static CReference aRefs[3000];
    static int32 ListSize(CReference* pListHead);
    static void Init();
    static void RemoveReferencesToPlayer();
    static void PruneAllReferencesInWorld();
};
