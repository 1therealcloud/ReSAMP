.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_541320
.text segment byte public use32 'CODE'
_sub_541320:
mov eax, dword ptr [ecx + 0124h]
cdq
idiv dword ptr [ecx + 0128h]
ret
db 090h,090h
.text ends
end
