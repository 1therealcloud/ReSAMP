.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87aec0:byte
public sub_782469
.text segment byte public use32 'CODE'
sub_782469:
mov eax, ecx
or dword ptr [eax + 024h], 0FFFFFFFFh
xor ecx, ecx
mov dword ptr [eax + 4], 5
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax], offset unk_87aec0
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [eax + 020h], ecx
mov dword ptr [eax + 028h], ecx
mov dword ptr [eax + 02Ch], ecx
ret
.text ends
end
