.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_5EAE10:near
public dummy_5EB930
.text segment byte public use32 'CODE'
dummy_5EB930:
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
call near ptr dummy_5EAE10
add esp, 014h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
