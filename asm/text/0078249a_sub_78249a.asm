.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87aec0:byte
public sub_78249a
.text segment byte public use32 'CODE'
sub_78249a:
mov edx, dword ptr [esp + 4]
mov eax, ecx
or dword ptr [eax + 024h], 0FFFFFFFFh
mov dword ptr [eax + 010h], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 014h], edx
mov edx, dword ptr [esp + 0Ch]
xor ecx, ecx
mov dword ptr [eax + 018h], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 4], 5
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax], offset unk_87aec0
mov dword ptr [eax + 01Ch], edx
mov dword ptr [eax + 020h], ecx
mov dword ptr [eax + 028h], ecx
mov dword ptr [eax + 02Ch], ecx
ret 010h
.text ends
end
