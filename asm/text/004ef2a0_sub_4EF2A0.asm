.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4EF2A0
.text segment byte public use32 'CODE'
_sub_4EF2A0:
xor eax, eax
mov ax, word ptr [ecx + 056h]
shr eax, 0Ch
db 066h,025h,01h,00h ; and ax, 1
ret
db 090h,090h
.text ends
end
