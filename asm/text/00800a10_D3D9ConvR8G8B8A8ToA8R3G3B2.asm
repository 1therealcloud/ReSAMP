.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvR8G8B8A8ToA8R3G3B2
.text segment byte public use32 'CODE'
_D3D9ConvR8G8B8A8ToA8R3G3B2:
mov ecx, dword ptr [esp + 4]
xor edx, edx
mov al, byte ptr [ecx + 1]
mov dl, byte ptr [ecx + 2]
and eax, 0E0h
shr edx, 3
or eax, edx
xor edx, edx
mov dh, byte ptr [ecx + 3]
mov cl, byte ptr [ecx]
shr eax, 3
or eax, edx
and ecx, 0E0h
or eax, ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
