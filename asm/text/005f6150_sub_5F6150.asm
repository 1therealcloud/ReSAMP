.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5F6150
.text segment byte public use32 'CODE'
_sub_5F6150:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], 0FFFFFFFFh
mov dword ptr [eax + 0Ch], ecx
mov byte ptr [eax + 010h], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
