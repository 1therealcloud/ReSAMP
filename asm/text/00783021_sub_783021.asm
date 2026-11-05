.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87af30:byte
public sub_783021
.text segment byte public use32 'CODE'
sub_783021:
push ebp
mov ebp, esp
mov eax, ecx
mov edx, dword ptr [ebp + 8]
xor ecx, ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [eax + 01Ch], ecx
mov ecx, dword ptr [ebp + 010h]
push esi
mov esi, dword ptr [ebp + 01Ch]
mov dword ptr [eax + 020h], ecx
mov ecx, dword ptr [ebp + 014h]
push edi
mov dword ptr [eax + 024h], ecx
mov ecx, dword ptr [ebp + 018h]
push 8
mov dword ptr [eax + 028h], ecx
pop ecx
lea edi, [eax + 030h]
mov dword ptr [eax + 4], 0Ch
mov dword ptr [eax], offset unk_87af30
mov dword ptr [eax + 010h], edx
rep movsd
pop edi
pop esi
pop ebp
ret 018h
.text ends
end
