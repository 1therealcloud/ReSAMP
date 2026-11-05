.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
public sub_4d6670
.text segment byte public use32 'CODE'
sub_4d6670:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax]
push esi
mov esi, dword ptr [esp + 8]
mov dword ptr [ecx + 010h], esi
mov edx, dword ptr [eax]
push eax
add edx, 018h
push offset sub_4d6670
push esi
mov dword ptr [eax], edx
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
