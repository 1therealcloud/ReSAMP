.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvR8G8B8A8ToX8B8G8R8
.text segment byte public use32 'CODE'
_D3D9ConvR8G8B8A8ToX8B8G8R8:
mov ecx, dword ptr [esp + 4]
xor eax, eax
xor edx, edx
mov al, byte ptr [ecx + 2]
mov dl, byte ptr [ecx + 1]
or eax, 0FFFFFF00h
shl eax, 8
or eax, edx
xor edx, edx
mov dl, byte ptr [ecx]
shl eax, 8
or eax, edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
