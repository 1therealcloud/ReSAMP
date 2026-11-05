.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4D6C70
.text segment byte public use32 'CODE'
_sub_4D6C70:
mov eax, ecx
or ecx, 0FFFFFFFFh
xor edx, edx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 0Ch], ecx
mov byte ptr [eax], dl
mov byte ptr [eax + 1], dl
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], edx
mov byte ptr [eax + 2], dl
mov byte ptr [eax + 3], cl
ret
db 090h
.text ends
end
