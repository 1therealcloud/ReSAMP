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
    // AddLodChild to HasLodChildBeenRendered are declared as libGTASA's DWARF and Android's header have them
    // (LodAtomicModelInfo.h, after Init), without bodies: no unit of libGTASA defines them, and this build has no code
    // for them
    void AddLodChild();
    int32 GetNumLodChildren();
    void AddLodChildRendered();
    void ResetLodRenderedCounter();
    bool HasLodChildBeenRendered();
};
