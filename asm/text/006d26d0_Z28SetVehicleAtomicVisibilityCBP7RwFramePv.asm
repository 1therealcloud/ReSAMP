.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern _Z28SetVehicleAtomicVisibilityCBP8RwObjectPv:near
public _Z28SetVehicleAtomicVisibilityCBP7RwFramePv
.text segment byte public use32 'CODE'
_Z28SetVehicleAtomicVisibilityCBP7RwFramePv:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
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
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
