.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4C5630
.text segment byte public use32 'CODE'
_sub_4C5630:
mov eax, ecx
mov word ptr [eax + 2], 0FFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
