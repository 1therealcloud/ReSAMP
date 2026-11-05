.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CVehicleStruct__constructor:near
extern _RwTexDictionaryFindNamedTexture:near
extern _ZN14CCarFXRenderer21InitialiseDirtTextureEv:near
extern _ZN14CLoadingScreen14NewChunkLoadedEv:near
extern _ZN17CVehicleModelInfo17CVehicleStructure11m_pInfoPoolE:byte
extern _ZN17CVehicleModelInfo17ms_pLightsTextureE:byte
extern _ZN17CVehicleModelInfo18LoadVehicleColoursEv:near
extern _ZN17CVehicleModelInfo19LoadEnvironmentMapsEv:near
extern _ZN17CVehicleModelInfo19LoadVehicleUpgradesEv:near
extern _ZN17CVehicleModelInfo19ms_pLightsOnTextureE:byte
extern _ZN9CTxdStore10AddTxdSlotEPKcS1_b:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern _ZN9CTxdStore6AddRefEi:near
extern _ZN9CTxdStore7LoadTxdEiPKc:near
extern _Znwj:near
extern _eh_handler_5b8f00:near
extern aModelsGenericV:byte
extern aVehicle:byte
extern aVehiclelights1:byte
extern aVehiclelightso:byte
extern aVehiclestruct:byte
extern vehicleTxd:byte
public _ZN17CVehicleModelInfo15SetupCommonDataEv
public loc_5b8f58
public loc_5b8f83
public loc_5b8f8b
public loc_5b8f93
public loc_5b8fee
public loc_5b8ff0
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo15SetupCommonDataEv:
push -1
push offset _eh_handler_5b8f00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
call near ptr _ZN17CVehicleModelInfo18LoadVehicleColoursEv
call near ptr _ZN14CLoadingScreen14NewChunkLoadedEv
call near ptr _ZN17CVehicleModelInfo19LoadVehicleUpgradesEv
call near ptr _ZN14CLoadingScreen14NewChunkLoadedEv
call near ptr _ZN17CVehicleModelInfo19LoadEnvironmentMapsEv
call near ptr _ZN14CLoadingScreen14NewChunkLoadedEv
push offset aVehicle
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
mov esi, eax
add esp, 4
cmp esi, -1
jne short loc_5b8f58
push offset aVehicle
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
add esp, 4
mov esi, eax
loc_5b8f58:
push offset aModelsGenericV
push esi
call near ptr _ZN9CTxdStore7LoadTxdEiPKc
push esi
call near ptr _ZN9CTxdStore6AddRefEi
add esp, 0Ch
cmp esi, -1
je short loc_5b8f93
mov eax, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov ecx, dword ptr [eax + 4]
cmp byte ptr [esi + ecx*1], 0
jns short loc_5b8f83
xor eax, eax
jmp short loc_5b8f8b
loc_5b8f83:
mov eax, dword ptr [eax]
lea edx, [esi + esi*2]
lea eax, [eax + edx*4]
loc_5b8f8b:
mov ecx, dword ptr [eax]
mov dword ptr ds:[vehicleTxd], ecx
loc_5b8f93:
mov edx, dword ptr ds:[vehicleTxd]
push offset aVehiclelights1
push edx
call near ptr _RwTexDictionaryFindNamedTexture
mov dword ptr ds:[_ZN17CVehicleModelInfo17ms_pLightsTextureE], eax
mov eax, dword ptr ds:[vehicleTxd]
push offset aVehiclelightso
push eax
call near ptr _RwTexDictionaryFindNamedTexture
mov dword ptr ds:[_ZN17CVehicleModelInfo19ms_pLightsOnTextureE], eax
call near ptr _ZN14CLoadingScreen14NewChunkLoadedEv
push 014h
call near ptr _Znwj
add esp, 014h
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
pop esi
je short loc_5b8fee
push offset aVehiclestruct
push 032h
mov ecx, eax
call near ptr _CPool_CVehicleStruct__constructor
jmp short loc_5b8ff0
loc_5b8fee:
xor eax, eax
loc_5b8ff0:
mov dword ptr [esp + 0Ch], 0FFFFFFFFh
mov dword ptr ds:[_ZN17CVehicleModelInfo17CVehicleStructure11m_pInfoPoolE], eax
call near ptr _ZN14CCarFXRenderer21InitialiseDirtTextureEv
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
