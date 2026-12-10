#pragma once

#include "AtomicModelInfo.h"

class CLodAtomicModelInfo : public CAtomicModelInfo
{
public:
    CLodAtomicModelInfo()
    {
    }
    virtual uint8 GetModelType()
    {
        return MI_TYPE_LOD;
    }
    virtual CLodAtomicModelInfo* AsLodAtomicModelInfoPtr()
    {
        return this;
    }
    virtual void Init();
    void AddLodChild();
    int32 GetNumLodChildren();
    void AddLodChildRendered();
    void ResetLodRenderedCounter();
    bool HasLodChildBeenRendered();
};
