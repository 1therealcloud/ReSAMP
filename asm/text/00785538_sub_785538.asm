.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_785538
.text segment byte public use32 'CODE'
sub_785538:
mov eax, dword ptr [ecx]
and eax, 0FF000000h
neg eax
sbb eax, eax
inc eax
ret
.text ends
end
