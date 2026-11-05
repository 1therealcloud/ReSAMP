.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvA8ToR8G8B8A8
.text segment byte public use32 'CODE'
_D3D9ConvA8ToR8G8B8A8:
mov eax, dword ptr [esp + 4]
mov cl, 0FFh
mov byte ptr [eax], cl
mov byte ptr [eax + 1], cl
mov byte ptr [eax + 2], cl
mov cl, byte ptr [esp + 8]
mov byte ptr [eax + 3], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
