.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_744DD0
.text segment byte public use32 'CODE'
_sub_744DD0:
mov eax, dword ptr [esp + 4]
shl eax, 4
add eax, ecx
xor ecx, ecx
mov dword ptr [eax], ecx
mov byte ptr [eax + 4], cl
mov byte ptr [eax + 5], cl
mov byte ptr [eax + 6], cl
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
