.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvL16ToR8G8B8A8
.text segment byte public use32 'CODE'
_D3D9ConvL16ToR8G8B8A8:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
shr eax, 8
mov byte ptr [ecx], al
mov byte ptr [ecx + 1], al
mov byte ptr [ecx + 2], al
mov byte ptr [ecx + 3], 0FFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
