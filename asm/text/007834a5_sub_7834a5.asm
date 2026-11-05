.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87af50:byte
public sub_7834a5
.text segment byte public use32 'CODE'
sub_7834a5:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
and dword ptr [eax + 8], 0
and dword ptr [eax + 0Ch], 0
mov dword ptr [eax + 010h], ecx
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 014h], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 4], 0Fh
mov dword ptr [eax], offset unk_87af50
mov dword ptr [eax + 018h], ecx
ret 0Ch
.text ends
end
