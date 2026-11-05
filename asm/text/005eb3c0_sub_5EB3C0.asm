.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_5EAE10:near
public _sub_5EB3C0
.text segment byte public use32 'CODE'
_sub_5EB3C0:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
push eax
push ecx
push edx
mov edx, dword ptr [esp + 010h]
push ecx
mov ecx, dword ptr [esp + 018h]
mov eax, esp
mov dword ptr [eax], ecx
push ecx
mov eax, esp
mov dword ptr [eax], edx
call near ptr dummy_5EAE10
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
