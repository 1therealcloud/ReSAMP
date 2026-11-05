.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvX8R8G8B8ToR8G8B8A8_0
.text segment byte public use32 'CODE'
_D3D9ConvX8R8G8B8ToR8G8B8A8_0:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
mov edx, ecx
shr edx, 010h
mov byte ptr [eax], dl
mov edx, ecx
shr edx, 8
mov byte ptr [eax + 1], dl
mov byte ptr [eax + 2], cl
mov byte ptr [eax + 3], 0FFh
ret
db 090h
.text ends
end
