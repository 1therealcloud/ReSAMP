.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvR8G8B8A8ToL6V5U5
.text segment byte public use32 'CODE'
_D3D9ConvR8G8B8A8ToL6V5U5:
mov ecx, dword ptr [esp + 4]
mov al, byte ptr [ecx + 2]
mov dl, byte ptr [ecx + 1]
and eax, 0FCh
and edx, 0F8h
shl eax, 6
or eax, edx
xor edx, edx
mov dl, byte ptr [ecx]
shl eax, 2
shr edx, 3
or eax, edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
