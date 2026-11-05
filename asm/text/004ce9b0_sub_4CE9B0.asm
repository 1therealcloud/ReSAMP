.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vt__CAnimBlendAssociation:byte
public _sub_4CE9B0
.text segment byte public use32 'CODE'
_sub_4CE9B0:
mov eax, ecx
xor ecx, ecx
mov edx, 03F800000h
mov dword ptr [eax], offset __vt__CAnimBlendAssociation
mov word ptr [eax + 0Eh], 0FFFFh
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], edx
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [eax + 020h], ecx
mov dword ptr [eax + 024h], edx
mov dword ptr [eax + 028h], ecx
mov word ptr [eax + 02Ch], 0FFFFh
mov word ptr [eax + 02Eh], cx
mov dword ptr [eax + 030h], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
ret
db 090h,090h
.text ends
end
