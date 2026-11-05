.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87aee0:byte
public sub_782733
.text segment byte public use32 'CODE'
sub_782733:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 4], 7
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax], offset unk_87aee0
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
ret
.text ends
end
