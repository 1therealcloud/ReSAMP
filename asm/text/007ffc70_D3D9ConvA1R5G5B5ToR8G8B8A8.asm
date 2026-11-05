.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvA1R5G5B5ToR8G8B8A8
public loc_7ffc82
public loc_7ffc86
.text segment byte public use32 'CODE'
_D3D9ConvA1R5G5B5ToR8G8B8A8:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
test ah, ah
jns short loc_7ffc82
mov byte ptr [ecx + 3], 0FFh
jmp short loc_7ffc86
loc_7ffc82:
mov byte ptr [ecx + 3], 0
loc_7ffc86:
mov edx, eax
shr edx, 7
and dl, 0F8h
mov byte ptr [ecx], dl
mov edx, eax
shr edx, 2
and dl, 0F8h
shl al, 3
mov byte ptr [ecx + 1], dl
mov byte ptr [ecx + 2], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
