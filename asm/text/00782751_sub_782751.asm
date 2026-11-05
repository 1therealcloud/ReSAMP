.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87aee0:byte
public sub_782751
.text segment byte public use32 'CODE'
sub_782751:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
and dword ptr [eax + 8], 0
and dword ptr [eax + 0Ch], 0
mov dword ptr [eax + 010h], ecx
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 4], 7
mov dword ptr [eax], offset unk_87aee0
mov dword ptr [eax + 014h], ecx
ret 8
.text ends
end
