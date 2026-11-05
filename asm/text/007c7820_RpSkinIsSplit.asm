.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpSkinIsSplit
.text segment byte public use32 'CODE'
_RpSkinIsSplit:
mov ecx, dword ptr [esp + 4]
xor eax, eax
cmp eax, dword ptr [ecx + 028h]
sbb eax, eax
neg eax
ret
db 090h,090h
.text ends
end
