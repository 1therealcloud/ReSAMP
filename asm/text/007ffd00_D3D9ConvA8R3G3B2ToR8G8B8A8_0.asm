.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvA8R3G3B2ToR8G8B8A8_0
.text segment byte public use32 'CODE'
_D3D9ConvA8R3G3B2ToR8G8B8A8_0:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov dl, al
and dl, 0E0h
mov byte ptr [ecx], dl
mov dl, al
and dl, 0FCh
shl dl, 3
mov byte ptr [ecx + 1], dl
mov dl, al
shl dl, 6
shr eax, 8
mov byte ptr [ecx + 2], dl
mov byte ptr [ecx + 3], al
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
