.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RemoveUpgradeCBP8RpAtomicPv:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern _Z28SetVehicleAtomicVisibilityCBP7RwFramePv:near
extern _Z28SetVehicleAtomicVisibilityCBP8RwObjectPv:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi:near
extern _ZN18CCustomCarPlateMgr29SetupClumpAfterVehicleUpgradeEP7RpClumpP10RpMaterialh:near
extern _ZN8CVehicle19CreateUpgradeAtomicEP14CBaseModelInfoPK15UpgradePosnDescP7RwFrameb:near
public _ZN8CVehicle10AddUpgradeEii
public loc_6dfaad
public loc_6dfac6
public loc_6dfadf
public loc_6dfaf8
public loc_6dfb0f
public loc_6dfb44
public loc_6dfb65
.text segment byte public use32 'CODE'
_ZN8CVehicle10AddUpgradeEii:
push ecx
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
push esi
push edi
mov edi, ecx
movsx eax, word ptr [edi + 022h]
mov ebp, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [ebp + 05Ch]
mov eax, ebx
shl eax, 5
lea esi, [eax + ecx*1 + 0B4h]
mov eax, dword ptr [edi + 018h]
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [esi + 01Ch]
push edx
push eax
call near ptr _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi
mov ecx, dword ptr [edi + 018h]
push ebx
push offset _Z15RemoveUpgradeCBP8RpAtomicPv
push ecx
mov dword ptr [esp + 02Ch], eax
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 024h]
add esp, 014h
push 0
push edx
push esi
push eax
mov ecx, edi
call near ptr _ZN8CVehicle19CreateUpgradeAtomicEP14CBaseModelInfoPK15UpgradePosnDescP7RwFrameb
cmp dword ptr [esi + 01Ch], 1
je near ptr loc_6dfb65
test ebx, ebx
jne short loc_6dfaad
mov ebp, dword ptr [ebp + 05Ch]
cmp dword ptr [ebp + 0130h], -1
je short loc_6dfb0f
lea esi, [ebp + 0114h]
jmp short loc_6dfb0f
loc_6dfaad:
cmp ebx, 1
jne short loc_6dfac6
mov ebp, dword ptr [ebp + 05Ch]
cmp dword ptr [ebp + 0150h], -1
je short loc_6dfb0f
lea esi, [ebp + 0134h]
jmp short loc_6dfb0f
loc_6dfac6:
cmp ebx, 2
jne short loc_6dfadf
mov ebp, dword ptr [ebp + 05Ch]
cmp dword ptr [ebp + 0170h], -1
je short loc_6dfb0f
lea esi, [ebp + 0154h]
jmp short loc_6dfb0f
loc_6dfadf:
cmp ebx, 6
jne short loc_6dfaf8
mov ebp, dword ptr [ebp + 05Ch]
cmp dword ptr [ebp + 01B0h], -1
je short loc_6dfb0f
lea esi, [ebp + 0194h]
jmp short loc_6dfb0f
loc_6dfaf8:
cmp ebx, 0Ch
jne short loc_6dfb0f
mov ebp, dword ptr [ebp + 05Ch]
cmp dword ptr [ebp + 0270h], -1
je short loc_6dfb0f
lea esi, [ebp + 0254h]
loc_6dfb0f:
mov ebx, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 010h]
push 1
push ebx
push esi
push ecx
mov ecx, edi
call near ptr _ZN8CVehicle19CreateUpgradeAtomicEP14CBaseModelInfoPK15UpgradePosnDescP7RwFrameb
test ebx, ebx
je short loc_6dfb44
push 1
push offset _Z28SetVehicleAtomicVisibilityCBP8RwObjectPv
push ebx
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
push 1
push offset _Z28SetVehicleAtomicVisibilityCBP7RwFramePv
push ebx
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
add esp, 018h
loc_6dfb44:
movsx edx, word ptr [edi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 024h]
xor ecx, ecx
mov cl, byte ptr [eax + 031h]
mov eax, dword ptr [edi + 018h]
push ecx
push edx
push eax
call near ptr _ZN18CCustomCarPlateMgr29SetupClumpAfterVehicleUpgradeEP7RpClumpP10RpMaterialh
add esp, 0Ch
loc_6dfb65:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 8
db 090h,090h,090h
.text ends
end
