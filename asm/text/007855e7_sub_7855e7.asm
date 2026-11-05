.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7855e7
.text segment byte public use32 'CODE'
sub_7855e7:
mov eax, dword ptr [ecx]
and eax, 0F0000000h
sub eax, 040000000h
neg eax
sbb eax, eax
inc eax
ret
.text ends
end
