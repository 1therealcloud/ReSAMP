.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern _Z28SetVehicleAtomicVisibilityCBP7RwFramePv:near
extern _Z28SetVehicleAtomicVisibilityCBP8RwObjectPv:near
public _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
public loc_6d271a
public loc_6d2736
.text segment byte public use32 'CODE'
_ZN8CVehicle22SetComponentVisibilityEP7RwFramej:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je short loc_6d2736
push edi
mov edi, dword ptr [esp + 010h]
cmp edi, 2
jne short loc_6d271a
or byte ptr [ecx + 042Ah], 1
loc_6d271a:
push edi
push offset _Z28SetVehicleAtomicVisibilityCBP8RwObjectPv
push esi
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
push edi
push offset _Z28SetVehicleAtomicVisibilityCBP7RwFramePv
push esi
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
add esp, 018h
pop edi
loc_6d2736:
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
