.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpHAnimFrameGetHierarchy:near
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
public _frameGetHAnimHierarchyCB
public loc_734a99
.text segment byte public use32 'CODE'
_frameGetHAnimHierarchyCB:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _RpHAnimFrameGetHierarchy
add esp, 4
test eax, eax
jne short loc_734a99
mov eax, dword ptr [esp + 0Ch]
push eax
push offset _frameGetHAnimHierarchyCB
push esi
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
add esp, 0Ch
mov eax, esi
pop esi
ret
loc_734a99:
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [ecx], eax
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
