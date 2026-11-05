.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvR5G6B5ToR8G8B8A8
.text segment byte public use32 'CODE'
_D3D9ConvR5G6B5ToR8G8B8A8:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov edx, eax
shr edx, 8
and dl, 0F8h
mov byte ptr [ecx + 3], 0FFh
mov byte ptr [ecx], dl
mov edx, eax
shr edx, 3
and dl, 0FCh
shl al, 3
mov byte ptr [ecx + 1], dl
mov byte ptr [ecx + 2], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
