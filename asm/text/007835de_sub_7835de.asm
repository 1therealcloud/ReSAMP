.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87af60:byte
public sub_7835de
public loc_783615
.text segment byte public use32 'CODE'
sub_7835de:
mov eax, dword ptr [esp + 8]
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov ebx, ecx
and dword ptr [ebx + 8], 0
and dword ptr [ebx + 0Ch], 0
test eax, eax
push edi
push 8
lea edi, [ebx + 010h]
pop ecx
mov dword ptr [ebx + 4], 0Eh
mov dword ptr [ebx], offset unk_87af60
rep movsd
mov dword ptr [ebx + 030h], eax
je short loc_783615
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 4]
loc_783615:
pop edi
pop esi
mov eax, ebx
pop ebx
ret 8
.text ends
end
