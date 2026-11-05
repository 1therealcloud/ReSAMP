.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87af70:byte
public sub_7836c1
.text segment byte public use32 'CODE'
sub_7836c1:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 4], 010h
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax], offset unk_87af70
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
ret
.text ends
end
