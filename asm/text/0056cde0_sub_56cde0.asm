.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_56cde0
.text segment byte public use32 'CODE'
sub_56cde0:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax], ecx
mov byte ptr [eax + 4], cl
mov byte ptr [eax + 5], cl
ret
db 090h,090h,090h
.text ends
end
