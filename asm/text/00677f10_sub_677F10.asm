.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_677F10
.text segment byte public use32 'CODE'
_sub_677F10:
xor eax, eax
mov word ptr [ecx + 0Ch], ax
mov word ptr [ecx + 0Eh], ax
ret
db 090h,090h,090h,090h,090h
.text ends
end
