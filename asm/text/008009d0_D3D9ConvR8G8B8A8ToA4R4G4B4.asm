.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvR8G8B8A8ToA4R4G4B4
.text segment byte public use32 'CODE'
_D3D9ConvR8G8B8A8ToA4R4G4B4:
mov ecx, dword ptr [esp + 4]
mov al, byte ptr [ecx + 3]
mov dl, byte ptr [ecx]
and eax, 0F0h
and edx, 0F0h
shl eax, 4
or eax, edx
mov dl, byte ptr [ecx + 1]
shl eax, 4
and edx, 0F0h
or eax, edx
xor edx, edx
mov dl, byte ptr [ecx + 2]
shr edx, 4
or eax, edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
