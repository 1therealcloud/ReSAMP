.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4f3940:near
public sub_4f3ce0
.text segment byte public use32 'CODE'
sub_4f3ce0:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
push eax
push ecx
mov ecx, dword ptr [esp + 014h]
push ecx
push ecx
mov eax, esp
push ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax], edx
mov eax, esp
mov dword ptr [eax], ecx
call near ptr sub_4f3940
add esp, 014h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
