.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87aef0:byte
public sub_78283c
.text segment byte public use32 'CODE'
sub_78283c:
push ebp
mov ebp, esp
mov eax, ecx
mov ecx, dword ptr [ebp + 8]
and dword ptr [eax + 8], 0
and dword ptr [eax + 0Ch], 0
mov dword ptr [eax + 010h], ecx
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [eax + 014h], ecx
mov ecx, dword ptr [ebp + 010h]
mov dword ptr [eax + 018h], ecx
mov ecx, dword ptr [ebp + 014h]
mov dword ptr [eax + 01Ch], ecx
mov ecx, dword ptr [ebp + 018h]
mov dword ptr [eax + 4], 8
mov dword ptr [eax], offset unk_87aef0
mov dword ptr [eax + 020h], ecx
pop ebp
ret 014h
.text ends
end
