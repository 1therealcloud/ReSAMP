.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvR8G8B8A8ToA8R8G8B8
.text segment byte public use32 'CODE'
_D3D9ConvR8G8B8A8ToA8R8G8B8:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
xor edx, edx
mov ch, byte ptr [eax + 3]
mov dl, byte ptr [eax + 1]
mov cl, byte ptr [eax]
shl ecx, 8
or ecx, edx
xor edx, edx
mov dl, byte ptr [eax + 2]
shl ecx, 8
or ecx, edx
mov eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
