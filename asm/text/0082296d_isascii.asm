.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ___isascii
.text segment byte public use32 'CODE'
___isascii:
cmp dword ptr [esp + 4], 080h
sbb eax, eax
neg eax
ret
.text ends
end
