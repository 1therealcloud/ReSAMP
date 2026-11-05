.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvL6V5U5ToR8G8B8A8_0
.text segment byte public use32 'CODE'
_D3D9ConvL6V5U5ToR8G8B8A8_0:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov dl, al
shl dl, 3
mov byte ptr [ecx], dl
mov edx, eax
shr edx, 2
shr eax, 8
and dl, 0F8h
and al, 0FCh
mov byte ptr [ecx + 1], dl
mov byte ptr [ecx + 2], al
mov byte ptr [ecx + 3], 0FFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
