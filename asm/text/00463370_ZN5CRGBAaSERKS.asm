.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN5CRGBAaSERKS_
.text segment byte public use32 'CODE'
_ZN5CRGBAaSERKS_:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov dl, byte ptr [ecx]
mov byte ptr [eax], dl
mov dl, byte ptr [ecx + 1]
mov byte ptr [eax + 1], dl
mov dl, byte ptr [ecx + 2]
mov byte ptr [eax + 2], dl
mov cl, byte ptr [ecx + 3]
mov byte ptr [eax + 3], cl
ret 4
db 090h
.text ends
end
