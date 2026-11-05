.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87af00:byte
public sub_782904
.text segment byte public use32 'CODE'
sub_782904:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 4], 9
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax], offset unk_87af00
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [eax + 020h], ecx
mov dword ptr [eax + 024h], ecx
mov dword ptr [eax + 028h], ecx
mov dword ptr [eax + 02Ch], ecx
mov dword ptr [eax + 030h], ecx
mov dword ptr [eax + 034h], ecx
mov dword ptr [eax + 038h], ecx
mov dword ptr [eax + 03Ch], ecx
ret
.text ends
end
