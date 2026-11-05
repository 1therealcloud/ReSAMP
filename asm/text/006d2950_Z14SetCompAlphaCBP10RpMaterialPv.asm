.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z14SetCompAlphaCBP10RpMaterialPv
.text segment byte public use32 'CODE'
_Z14SetCompAlphaCBP10RpMaterialPv:
mov eax, dword ptr [esp + 4]
mov cl, byte ptr [esp + 8]
mov byte ptr [eax + 7], cl
ret
db 090h,090h,090h,090h
.text ends
end
