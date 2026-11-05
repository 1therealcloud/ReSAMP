.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvA8R8G8B8ToR8G8B8A8
.text segment byte public use32 'CODE'
_D3D9ConvA8R8G8B8ToR8G8B8A8:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov edx, eax
shr edx, 010h
mov byte ptr [ecx], dl
mov edx, eax
mov byte ptr [ecx + 2], al
shr edx, 8
shr eax, 018h
mov byte ptr [ecx + 1], dl
mov byte ptr [ecx + 3], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
