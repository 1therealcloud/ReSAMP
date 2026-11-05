.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPedAnimation__constructor
.text segment byte public use32 'CODE'
CPedAnimation__constructor:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], 0FFFFFFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
