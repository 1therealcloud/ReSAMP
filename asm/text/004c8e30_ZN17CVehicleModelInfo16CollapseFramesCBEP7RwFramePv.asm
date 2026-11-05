.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern _ZN17CVehicleModelInfo13MoveObjectsCBEP8RwObjectPv:near
public _ZN17CVehicleModelInfo16CollapseFramesCBEP7RwFramePv
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo16CollapseFramesCBEP7RwFramePv:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
push edi
push offset _ZN17CVehicleModelInfo16CollapseFramesCBEP7RwFramePv
push esi
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
push edi
push offset _ZN17CVehicleModelInfo13MoveObjectsCBEP8RwObjectPv
push esi
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
push esi
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 01Ch
pop edi
mov eax, esi
pop esi
ret
.text ends
end
