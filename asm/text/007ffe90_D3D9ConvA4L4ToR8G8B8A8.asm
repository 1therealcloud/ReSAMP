.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9ConvA4L4ToR8G8B8A8
public loc_7ffeb2
.text segment byte public use32 'CODE'
_D3D9ConvA4L4ToR8G8B8A8:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
mov al, cl
shl al, 4
cmp ecx, 0F0h
mov byte ptr [edx], al
mov byte ptr [edx + 1], al
mov byte ptr [edx + 2], al
jb short loc_7ffeb2
mov byte ptr [edx + 3], 0FFh
ret
loc_7ffeb2:
and cl, 0F0h
mov byte ptr [edx + 3], cl
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
