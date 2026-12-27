#pragma once

#include "../Multiplayer/NetGame.h"

class CObject;
class CMatrix;
class CPed;

// SetPlayerAttachedObject: up to 10 objects per player, placed on a ped bone every frame (sa-mp's ped accessories)

#define MAX_PLAYER_ATTACHED_OBJECTS 10

void PlayerAttachObject(uint16 wPlayerID, int iIndex, const NET_ATTACHED_OBJECT* pInfo);
void PlayerRemoveAttachedObject(uint16 wPlayerID, int iIndex);
void PlayerRemoveAllAttachedObjects(uint16 wPlayerID);
void RemoveAllAttachedObjects();
// every frame, after the peds are animated
void RemoveStaleAttachedObjects();
void ProcessAttachedObjects();
// the ped that carries the object, null if none does
CPed* GetAttachedObjectPed(CObject* pObject);
// local player's slot for the object editor, the info is live and moves the object next frame
NET_ATTACHED_OBJECT* GetLocalAttachedObject(int iIndex, CObject** ppObject, CMatrix* pBoneMatrix);
