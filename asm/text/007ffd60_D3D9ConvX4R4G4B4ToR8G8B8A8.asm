.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvX4R4G4B4ToR8G8B8A8
.text segment byte public use32 'CODE'
_D3D9ConvX4R4G4B4ToR8G8B8A8:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov edx, eax
shr edx, 4
and dl, 0F0h
mov byte ptr [ecx + 3], 0FFh
mov byte ptr [ecx], dl
mov dl, al
and dl, 0F0h
shl al, 4
mov byte ptr [ecx + 1], dl
mov byte ptr [ecx + 2], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
