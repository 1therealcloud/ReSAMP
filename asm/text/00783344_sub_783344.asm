.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87af40:byte
public sub_783344
.text segment byte public use32 'CODE'
sub_783344:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
and dword ptr [eax + 8], 0
and dword ptr [eax + 0Ch], 0
push esi
mov esi, dword ptr [esp + 014h]
mov dword ptr [eax + 010h], ecx
mov ecx, dword ptr [esp + 0Ch]
push edi
mov dword ptr [eax + 018h], ecx
mov ecx, dword ptr [esp + 014h]
push 8
mov dword ptr [eax + 01Ch], ecx
pop ecx
lea edi, [eax + 020h]
mov dword ptr [eax + 4], 0Dh
mov dword ptr [eax], offset unk_87af40
rep movsd
pop edi
pop esi
ret 010h
.text ends
end
