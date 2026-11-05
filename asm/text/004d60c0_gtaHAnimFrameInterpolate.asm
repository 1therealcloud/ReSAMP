.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _gtaHAnimFrameInterpolate
.text segment byte public use32 'CODE'
_gtaHAnimFrameInterpolate:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
mov dword ptr [eax + 0Ch], 03F800000h
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
ret
db 090h
.text ends
end
