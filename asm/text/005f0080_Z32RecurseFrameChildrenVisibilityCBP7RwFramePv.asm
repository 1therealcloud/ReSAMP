.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern _Z24SetPedAtomicVisibilityCBP8RwObjectPv:near
public _Z32RecurseFrameChildrenVisibilityCBP7RwFramePv
.text segment byte public use32 'CODE'
_Z32RecurseFrameChildrenVisibilityCBP7RwFramePv:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push eax
push offset _Z24SetPedAtomicVisibilityCBP8RwObjectPv
push esi
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
push 0
push offset _Z32RecurseFrameChildrenVisibilityCBP7RwFramePv
push esi
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
add esp, 018h
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
