.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87af40:byte
public sub_78328e
.text segment byte public use32 'CODE'
sub_78328e:
fld qword ptr [esp + 8]
mov eax, ecx
mov ecx, dword ptr [esp + 4]
fstp qword ptr [eax + 018h]
and dword ptr [eax + 8], 0
and dword ptr [eax + 0Ch], 0
push esi
mov esi, dword ptr [esp + 014h]
push edi
push 8
mov dword ptr [eax + 010h], ecx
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
