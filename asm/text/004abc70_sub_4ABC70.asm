.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4ABC70
.text segment byte public use32 'CODE'
_sub_4ABC70:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 8], cl
mov byte ptr [eax + 9], cl
mov byte ptr [eax + 0Ah], cl
mov byte ptr [eax + 0Bh], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
