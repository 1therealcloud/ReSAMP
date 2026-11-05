.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpHAnimFrameGetHierarchy:near
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern _frameGetHAnimHierarchyCB:near
public _Z25GetAnimHierarchyFromFrameP7RwFrame
public loc_734ae4
public loc_734ae8
public loc_734b03
.text segment byte public use32 'CODE'
_Z25GetAnimHierarchyFromFrameP7RwFrame:
push ecx
push esi
mov esi, dword ptr [esp + 0Ch]
push esi
mov dword ptr [esp + 8], 0
call near ptr _RpHAnimFrameGetHierarchy
add esp, 4
test eax, eax
jne short loc_734ae4
lea eax, [esp + 4]
push eax
push offset _frameGetHAnimHierarchyCB
push esi
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
mov eax, dword ptr [esp + 010h]
add esp, 0Ch
jmp short loc_734ae8
loc_734ae4:
mov dword ptr [esp + 4], eax
loc_734ae8:
test eax, eax
jne short loc_734b03
lea ecx, [esp + 4]
push ecx
push offset _frameGetHAnimHierarchyCB
push esi
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
mov eax, dword ptr [esp + 010h]
add esp, 0Ch
loc_734b03:
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
