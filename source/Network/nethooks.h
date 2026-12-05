#pragma once

// same as netgame.h, so game code can size per-player tables without the net headers
#define MAX_PLAYERS 1004

// explicit calls from engine code into the net game; all return the engine default when not connected

class CPed;
class CPlayerPed;
class CVehicle;
class CEntity;
class CObject;
class CVector;
class CColPoint;
struct RpClump;

// Peds/PlayerPed.cpp CPlayerPed::ProcessControl: swap in a remote player's synced pad/aim around its processing
// returns true when state was swapped and NetHook_PlayerPedProcessControlEnd must be called (remoteplayer.cpp)
bool NetHook_PlayerPedProcessControlBegin(CPlayerPed* pPed);
void NetHook_PlayerPedProcessControlEnd(CPlayerPed* pPed);
// Core/World.cpp CWorld::Process: same swap around a remote-driven vehicle's ProcessControl (remoteplayer.cpp)
bool NetHook_VehicleProcessControlBegin(CVehicle* pVehicle);
void NetHook_VehicleProcessControlEnd(CVehicle* pVehicle);

// local player asks to enter a vehicle as driver; false cancels it (locked, etc.) (localplayer.cpp)
bool NetHook_LocalPlayerEnterVehicle(CVehicle* pVehicle, bool bPassenger);
// local player starts leaving its vehicle (localplayer.cpp); true when it was warped out of a train instead and the
// engine must not queue the leave task
bool NetHook_LocalPlayerExitVehicle(CVehicle* pVehicle);

// damage dealt to pVictim by pAttacker; true blocks the engine from applying it (localplayer.cpp)
bool NetHook_PedDamage(CPed* pVictim, CEntity* pAttacker, int iWeapon, float fDamage, int iBodyPart);

// sa-mp's shot hooks (Weapons/PedShots.cpp): CWeapon::Fire's instant hit and sniper calls, true when they were taken over
bool NetHook_WeaponFire(CEntity* pShooter);
// around the shot line of sight in FireInstantHit and CBulletInfo::Update, true clears the result
void NetHook_ShotLineBegin(const CVector& vecOrigin, CVector& vecTarget);
bool NetHook_ShotLineEnd(const CVector& vecOrigin, CColPoint& colPoint, CEntity*& pHit);
// FireSniper's AddBullet, true when the bullet was added and run
bool NetHook_SniperBullet(CEntity* pOwner, int iWeaponType, const CVector& vecPos, const CVector& vecVelocity);

// Control/pickups.cpp: the local player collected engine pickup slot iIndex (pickuppool.cpp)
void NetHook_PickupCollected(int iIndex);

// Vehicles/Vehicle.cpp CVehicle::InflictDamage: true when vehicle friendly fire blocks a teammate hurting the
// vehicle the local player drives (vehiclepool.cpp)
bool NetHook_BlockVehicleDamage(CVehicle* pVehicle, CEntity* pInflictor);

// Vehicles/Vehicle.cpp, Automobile.cpp, AEVehicleAudioEntity.cpp: true for a server vehicle created with a siren (vehiclepool.cpp)
bool NetHook_VehicleHasSiren(const CVehicle* pVehicle);

// Vehicles/Vehicle.cpp DoVehicleLights: the server set ManualVehicleEngineAndLights (vehiclepool.cpp)
bool NetHook_ManualVehicleControl();

// Vehicles/Automobile.cpp, Bike.cpp, Core/Physical.cpp ProcessEntityCollision: true when two driven vehicles must not collide (vehiclepool.cpp)
bool NetHook_BlockVehicleCollision(CEntity* pThis, CEntity* pOther);
// Collision/Collision.cpp camera cone cast: true while /DisableVehicleCollisions holds (vehiclepool.cpp)
bool NetHook_VehicleCollisionsDisabled();

// Vehicles/Automobile.cpp CAutomobile::BreakTowLink: true while a remote driver's vehicle tows pTowed (vehiclepool.cpp)
bool NetHook_BlockBreakTowLink(CVehicle* pTowed);

// Text/Text.cpp CText::Get: text for the SAMPHED/SAMPRW1/SAMPRW2/SAMPcrr menu keys, null for any other key (menupool.cpp)
char* NetHook_MenuText(const char* szKey);

// Objects/Object.cpp CObject::Render: swap in SetObjectMaterial overrides around the render; true when swapped and
// NetHook_ObjectRenderEnd must be called (Objects/ObjectMaterial.cpp)
bool NetHook_ObjectRenderBegin(CObject* pObject);
void NetHook_ObjectRenderEnd(CObject* pObject);
// Animation/AnimManager.cpp AddAnimation/BlendAnimation by group and id: the local ped's last queued anim,
// packed by sa-mp when no named anim task runs (Animation/PedAnims.cpp); fDelta < 0 keeps the last blend
void NetHook_PedAnimationQueued(RpClump* pClump, int iGroup, int iAnim, float fDelta);

// FrontEnd/hud.cpp CHud::Draw: /hudscalefix around the radar and the crosshair; true when the scale changed and
// NetHook_HudScaleFixEnd must be called (cmdprocs.cpp)
bool NetHook_HudScaleFixBegin(bool bCrossHair);
void NetHook_HudScaleFixEnd();
// Peds/PlayerPed.cpp ProcessAnimGroups: the cj motion groups only when the server set UsePlayerPedAnims, true
// outside a net game (netgame.cpp)
bool NetHook_UsePlayerPedAnims();
// Core/Camera.cpp CCamera::Fade: sa-mp's first Spawn turns every later fade off for good (ret 8 at 0x50ac20),
// so death goes straight to the respawn (localplayer.cpp)
bool NetHook_CameraFadeDisabled();
// Audio/AEWeatherAudioEntity.cpp UpdateParameters: PlayerPlaySound 1 silences the wind and city noise as an
// interior would, until sound 0 (netgame.cpp)
bool NetHook_OutdoorAmbienceDisabled();
// FrontEnd/hud.cpp CHud::Draw: the hud and the radar are off while sa-mp's EnableHUD(FALSE) state holds (gui.cpp)
bool NetHook_HudHidden();
bool NetHook_StatsLocked();
bool NetHook_GuiCursorVisible();
// Core/Game.cpp D3DDeviceRestoreCallback: sa-mp's OnLostDevice, style 5 textdraw previews are released and
// rendered again (gui.cpp)
void NetHook_DeviceRestored();
// Core/Renderer.cpp CObject::SetupLighting: false when /togobjlight turned script object lighting off (cmdprocs.cpp)
bool NetHook_ObjectLighting(CObject* pObject);

// radar draw: gang zones are drawn under the blips (gangzonepool.cpp)
void NetHook_DrawRadarAreas();

// Peds/Ped.cpp CPed::GetWeaponSkill: a remote player ped's own skill stat; false uses CStats (Peds/PedSpecialActions.cpp)
bool NetHook_PedWeaponSkillStat(CPed* pPed, int iStatIndex, float* pfValue);
// Buildings/IplStore.cpp: RemoveBuildingForPlayer (Buildings/RemovedBuildings.cpp). IplEntityAdding is false when a removal covers an
// ipl entity being streamed in (it stays out of the world); IsEntityRemoved guards re-adds; EntityDeleting drops a
// deleted entity from the removed list
bool NetHook_IplEntityAdding(CEntity* pEntity);
bool NetHook_IsEntityRemoved(CEntity* pEntity);
void NetHook_EntityDeleting(CEntity* pEntity);

// FrontEnd/Radar.cpp CRadar::GetRadarTraceColour: sa-mp replaces it with its player colour table lookup; false when
// not connected (playerpool.cpp)
bool NetHook_RadarTraceColour(unsigned int nColourIndex, unsigned int* pColour);

// Core/World.cpp CWorld::Process, after ProcessAttachedEntities: the local player's surfing physics (localplayer.cpp)
void NetHook_WorldAttachedEntitiesProcessed();

// game-side lookups into the net game for Peds/, Weapons/ and Core/ code (playerpool.cpp, objectpool.cpp)
// a net game is running
bool NetHook_IsConnected();
// a net game with a player pool is running
bool NetHook_PlayerPoolActive();
// the following need NetHook_PlayerPoolActive
unsigned short NetHook_GetLocalPlayerID();
int NetHook_GetLastPlayerID();
bool NetHook_IsPlayerSlotUsed(unsigned short wPlayerID);
// the ped of remote player wPlayerID, null when there is none
CPed* NetHook_GetRemotePlayerPed(unsigned short wPlayerID);
// CPed::FireWeapon: swap in the synced control state of the remote player owning pPed; true when swapped and
// NetHook_RemoteShotEnd must be called
bool NetHook_RemoteShotBegin(CPed* pPed);
void NetHook_RemoteShotEnd(CPed* pPed);
// CLocalPlayer::SendBullet; false when there is no local player
bool NetHook_SendBullet(CEntity* pHit, const CVector& vecOrigin, const CVector& vecTarget, const CVector& vecOffset);
// the object with server id wObjectID, null when not connected or not there (objectpool.cpp)
CObject* NetHook_GetObjectByID(unsigned short wObjectID);
