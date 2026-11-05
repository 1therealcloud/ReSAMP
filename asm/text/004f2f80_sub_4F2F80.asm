.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4F2F80
.text segment byte public use32 'CODE'
_sub_4F2F80:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax], ecx
mov byte ptr [eax + 4], cl
mov byte ptr [eax + 5], cl
mov word ptr [eax + 6], cx
mov dword ptr [eax + 018h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
