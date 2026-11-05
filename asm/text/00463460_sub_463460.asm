.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_463460
.text segment byte public use32 'CODE'
_sub_463460:
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [edx]
mov ax, word ptr [ecx]
add ecx, 2
mov dword ptr [edx], ecx
ret
db 090h
.text ends
end
