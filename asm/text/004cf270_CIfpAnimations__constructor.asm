.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CIfpAnimations__constructor
.text segment byte public use32 'CODE'
CIfpAnimations__constructor:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 4], ecx
mov word ptr [eax + 8], cx
mov byte ptr [eax + 0Ah], cl
mov byte ptr [eax + 0Bh], cl
mov dword ptr [eax + 0Ch], 0FFFFFFFFh
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
ret
db 090h
.text ends
end
