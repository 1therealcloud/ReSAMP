.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87af40:byte
public sub_7832fe
public loc_78333c
.text segment byte public use32 'CODE'
sub_7832fe:
mov eax, dword ptr [esp + 4]
push ebx
mov ebx, ecx
and dword ptr [ebx + 8], 0
and dword ptr [ebx + 0Ch], 0
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov dword ptr [ebx + 010h], eax
mov eax, dword ptr [esp + 014h]
test eax, eax
push 8
lea edi, [ebx + 020h]
pop ecx
mov dword ptr [ebx + 4], 0Dh
mov dword ptr [ebx], offset unk_87af40
mov dword ptr [ebx + 018h], eax
rep movsd
je short loc_78333c
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 4]
loc_78333c:
pop edi
pop esi
mov eax, ebx
pop ebx
ret 0Ch
.text ends
end
