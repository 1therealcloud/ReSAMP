.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7851ab
.text segment byte public use32 'CODE'
sub_7851ab:
mov eax, ecx
or dword ptr [eax + 02Ch], 0FFFFFFFFh
xor ecx, ecx
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [eax + 020h], ecx
mov dword ptr [eax + 024h], ecx
mov dword ptr [eax + 028h], ecx
mov dword ptr [eax + 030h], ecx
mov dword ptr [eax + 034h], ecx
ret
.text ends
end
