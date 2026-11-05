.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern _Z16InitModelIndicesv:near
extern _ZN10CCollision4InitEv:near
extern _ZN10CCullZones4InitEv:near
extern _ZN10CGameLogic17InitAtStartOfGameEv:near
extern _ZN10CModelInfo10InitialiseEv:near
extern _ZN10COcclusion4InitEv:near
extern _ZN10CPlaceable15InitMatrixArrayEv:near
extern _ZN10CSetPieces4InitEv:near
extern _ZN10CStreaming11ReadIniFileEv:near
extern _ZN10CStreaming13InitImageListEv:near
extern _ZN11CAudioZones4InitEv:near
extern _ZN11CReferences4InitEv:near
extern _ZN11CTagManager4InitEv:near
extern _ZN12CAnimManager10InitialiseEv:near
extern _ZN12CCutsceneMgr10InitialiseEv:near
extern _ZN12CUserDisplay4InitEv:near
extern _ZN13CQuadTreeNode8InitPoolEv:near
extern _ZN14CConversations5ClearEv:near
extern _ZN16CTaskSimpleFight13LoadMeleeDataEv:near
extern _ZN17CEntryExitManager4InitEv:near
extern _ZN17CStuntJumpManager4InitEv:near
extern _ZN17CTheCarGenerators4InitEv:near
extern _ZN17CVehicleRecording4InitEv:near
extern _ZN18CCustomRoadsignMgr10InitialiseEv:near
extern _ZN25CPedToPlayerConversations5ClearEv:near
extern _ZN4Fx_c4InitEv:near
extern _ZN5CGame8aDatFileE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN5CGame9currLevelE:byte
extern _ZN6CBirds4InitEv:near
extern _ZN6CCheat11ResetCheatsEv:near
extern _ZN6CCover4InitEv:near
extern _ZN6CDebug19DebugInitTextBufferEv:near
extern _ZN6CMaths15InitMathsTablesEv:near
extern _ZN6CPools10InitialiseEv:near
extern _ZN6CWorld10InitialiseEv:near
extern _ZN8CCarCtrl4InitEv:near
extern _ZN8CGarages4InitEv:near
extern _ZN8CIniFile11LoadIniFileEv:near
extern _ZN8CPickups4InitEv:near
extern _ZN8CRestart10InitialiseEv:near
extern _ZN8CWeather4InitEv:near
extern _ZN9CGangWars17InitAtStartOfGameEv:near
extern _ZN9CMessages31ClearAllMessagesDisplayedByGameEh:near
extern _ZN9CMessages4InitEv:near
extern _ZN9CPathFind23AllocatePathFindInfoMemEv:near
extern _ZN9CPathFind4InitEv:near
extern _ZN9CPlantMgr10InitialiseEv:near
extern _ZN9CTheZones4InitEv:near
extern _ZN9CTxdStore10AddTxdSlotEPKcS1_b:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore6AddRefEi:near
extern _ZN9CTxdStore6CreateEi:near
extern _ZN9CTxdStore7LoadTxdEiPKc:near
extern aGeneric:byte
extern aModelsParticle:byte
extern aParticle:byte
extern dummy_730AC0:near
extern g_fx:byte
extern gameTxdSlot:byte
public _ZN5CGame5Init1EPKc
public loc_5bf850
public loc_5bf8fd
public loc_5bf900
.text segment byte public use32 'CODE'
_ZN5CGame5Init1EPKc:
call near ptr _ZN6CMaths15InitMathsTablesEv
mov eax, dword ptr [esp + 4]
mov edx, offset _ZN5CGame8aDatFileE
sub edx, eax
loc_5bf850:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_5bf850
push esi
call near ptr _ZN6CPools10InitialiseEv
call near ptr _ZN10CPlaceable15InitMatrixArrayEv
call near ptr _ZN8CIniFile11LoadIniFileEv
push 0
call near ptr dummy_730AC0
push offset aGeneric
mov dword ptr ds:[_ZN5CGame9currLevelE], 0
mov dword ptr ds:[_ZN5CGame8currAreaE], 0
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
push eax
mov dword ptr ds:[gameTxdSlot], eax
call near ptr _ZN9CTxdStore6CreateEi
mov eax, dword ptr ds:[gameTxdSlot]
push eax
call near ptr _ZN9CTxdStore6AddRefEi
push offset aParticle
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
mov esi, eax
push offset aModelsParticle
push esi
call near ptr _ZN9CTxdStore7LoadTxdEiPKc
push esi
call near ptr _ZN9CTxdStore6AddRefEi
mov ecx, dword ptr ds:[gameTxdSlot]
push ecx
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
add esp, 024h
call near ptr _ZN10CGameLogic17InitAtStartOfGameEv
call near ptr _ZN9CGangWars17InitAtStartOfGameEv
call near ptr _ZN14CConversations5ClearEv
call near ptr _ZN25CPedToPlayerConversations5ClearEv
call near ptr _ZN13CQuadTreeNode8InitPoolEv
call near ptr _ZN9CPlantMgr10InitialiseEv
test al, al
pop esi
je short loc_5bf8fd
call near ptr _ZN18CCustomRoadsignMgr10InitialiseEv
test al, al
jne short loc_5bf900
loc_5bf8fd:
xor al, al
ret
loc_5bf900:
call near ptr _ZN11CReferences4InitEv
call near ptr _ZN6CDebug19DebugInitTextBufferEv
call near ptr _ZN11CTagManager4InitEv
call near ptr _ZN8CWeather4InitEv
call near ptr _ZN6CCover4InitEv
call near ptr _ZN10CCullZones4InitEv
call near ptr _ZN10COcclusion4InitEv
call near ptr _ZN10CCollision4InitEv
call near ptr _ZN6CBirds4InitEv
call near ptr _ZN17CEntryExitManager4InitEv
call near ptr _ZN17CStuntJumpManager4InitEv
call near ptr _ZN10CSetPieces4InitEv
call near ptr _ZN9CTheZones4InitEv
call near ptr _ZN12CUserDisplay4InitEv
call near ptr _ZN9CMessages4InitEv
push 0
call near ptr _ZN9CMessages31ClearAllMessagesDisplayedByGameEh
add esp, 4
call near ptr _ZN17CVehicleRecording4InitEv
call near ptr _ZN8CRestart10InitialiseEv
call near ptr _ZN6CWorld10InitialiseEv
call near ptr _ZN12CAnimManager10InitialiseEv
call near ptr _ZN12CCutsceneMgr10InitialiseEv
call near ptr _ZN8CCarCtrl4InitEv
call near ptr _Z16InitModelIndicesv
call near ptr _ZN10CModelInfo10InitialiseEv
call near ptr _ZN8CPickups4InitEv
call near ptr _ZN17CTheCarGenerators4InitEv
call near ptr _ZN8CGarages4InitEv
call near ptr _ZN11CAudioZones4InitEv
call near ptr _ZN10CStreaming13InitImageListEv
call near ptr _ZN10CStreaming11ReadIniFileEv
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind4InitEv
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind23AllocatePathFindInfoMemEv
call near ptr _ZN16CTaskSimpleFight13LoadMeleeDataEv
call near ptr _ZN6CCheat11ResetCheatsEv
mov ecx, offset g_fx
call near ptr _ZN4Fx_c4InitEv
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
