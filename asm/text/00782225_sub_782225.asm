.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87aea0:byte
public sub_782225
.text segment byte public use32 'CODE'
sub_782225:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 4], 3
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax], offset unk_87aea0
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], ecx
ret
.text ends
end
