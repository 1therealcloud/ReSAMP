.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CCollisionDataC2Ev
.text segment byte public use32 'CODE'
_ZN14CCollisionDataC2Ev:
mov eax, ecx
mov dl, byte ptr [eax + 7]
xor ecx, ecx
and dl, 0F8h
mov word ptr [eax], cx
mov word ptr [eax + 2], cx
mov word ptr [eax + 4], cx
mov byte ptr [eax + 6], cl
mov byte ptr [eax + 7], dl
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [eax + 020h], ecx
mov dword ptr [eax + 024h], ecx
mov dword ptr [eax + 028h], ecx
mov dword ptr [eax + 02Ch], ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
