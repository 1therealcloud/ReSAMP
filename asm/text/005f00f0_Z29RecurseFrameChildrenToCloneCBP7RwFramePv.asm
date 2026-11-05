.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameCreatev:near
extern _Z15RwFrameAddChildP7RwFrameS0_:near
extern _Z16RwFrameTransformP7RwFramePK11RwMatrixTag15RwOpCombineType:near
extern _Z20CloneAtomicToFrameCBP8RwObjectPv:near
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
public _Z29RecurseFrameChildrenToCloneCBP7RwFramePv
.text segment byte public use32 'CODE'
_Z29RecurseFrameChildrenToCloneCBP7RwFramePv:
push esi
push edi
call near ptr _Z13RwFrameCreatev
mov esi, eax
mov eax, dword ptr [esp + 010h]
push esi
push eax
call near ptr _Z15RwFrameAddChildP7RwFrameS0_
mov edi, dword ptr [esp + 014h]
push 0
lea ecx, [edi + 010h]
push ecx
push esi
call near ptr _Z16RwFrameTransformP7RwFramePK11RwMatrixTag15RwOpCombineType
push esi
push offset _Z20CloneAtomicToFrameCBP8RwObjectPv
push edi
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
push esi
push offset _Z29RecurseFrameChildrenToCloneCBP7RwFramePv
push edi
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
add esp, 02Ch
pop edi
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
