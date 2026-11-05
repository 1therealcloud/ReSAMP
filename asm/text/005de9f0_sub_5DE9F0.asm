.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5DE9F0
.text segment byte public use32 'CODE'
_sub_5DE9F0:
mov edx, dword ptr [ecx + 0530h]
xor eax, eax
cmp edx, 032h
sete al
ret
db 090h
.text ends
end
