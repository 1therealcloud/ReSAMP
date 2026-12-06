#include "TaskTypes.h"

#include "../Peds/Ped.h"
#include "../Vehicles/handlingMgr.h"
#include "Task.h"
#include "TaskFlee.h"

uint8 CTaskCategories::ComputeTaskCategory(const CTask* pTask)
{
    uint8 iTaskCategory = 0;
    if (pTask)
        iTaskCategory = TASK_CATEGORY_ANY;

    bool bIsKillPedTask;
    bool bIsKillPlayerTask;
    IsKillPedTask(pTask, bIsKillPedTask, bIsKillPlayerTask);
    if (bIsKillPedTask)
        iTaskCategory = TASK_CATEGORY_KILL_OR_FLEE;

    bool bIsFollowPedTask;
    bool bIsFollowPlayerTask;
    IsKillPedTask(pTask, bIsFollowPedTask, bIsFollowPlayerTask);
    if (bIsFollowPedTask)
        iTaskCategory = TASK_CATEGORY_FOLLOW;

    bool bIsFleePedTask;
    bool bIsFleePlayerTask;
    IsKillPedTask(pTask, bIsFleePedTask, bIsFleePlayerTask);
    if (bIsFleePedTask)
        iTaskCategory = TASK_CATEGORY_KILL_OR_FLEE;

    return iTaskCategory;
}

void CTaskCategories::IsKillPedTask(const CTask* pTask, bool& bIsKillPedTask, bool& bIsKillPlayerTask)
{
    bIsKillPedTask = false;
    bIsKillPlayerTask = false;

    const int iTaskType = pTask->GetTaskType();
    switch (iTaskType)
    {
        case CTaskTypes::TASK_SIMPLE_FIGHT_CTRL:
        case CTaskTypes::TASK_SIMPLE_GUN_CTRL:
        case CTaskTypes::TASK_SIMPLE_THROW_CTRL:
            bIsKillPedTask = true;
            break;
    }
}

void CTaskCategories::IsFollowPedTask(const CTask* pTask, bool& bIsFollowPedTask, bool& bIsFollowPlayerTask)
{
    bIsFollowPedTask = false;
    bIsFollowPlayerTask = false;
}
