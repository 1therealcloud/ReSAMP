.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_43E170
.text segment byte public use32 'CODE'
_sub_43E170:
mov al, byte ptr [ecx + 036h]
and al, 7
sub al, 4
neg al
sbb eax, eax
inc eax
ret
db 090h,090h,090h
.text ends
end
