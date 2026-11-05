.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN6CPedIKC2EP4CPed
.text segment byte public use32 'CODE'
_ZN6CPedIKC2EP4CPed:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], ecx
xor ecx, ecx
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
