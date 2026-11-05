.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781f55:near
extern unk_87af40:byte
public sub_7831f3
public loc_783238
public loc_78324e
.text segment byte public use32 'CODE'
sub_7831f3:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov ebx, ecx
and dword ptr [ebx + 8], 0
and dword ptr [ebx + 0Ch], 0
push edi
mov dword ptr [ebx + 4], 0Dh
mov dword ptr [ebx], offset unk_87af40
lea eax, [ebx + 010h]
mov edi, eax
movsd
movsd
movsd
movsd
cmp dword ptr [eax], 5
mov esi, dword ptr [esp + 014h]
push 8
lea edi, [ebx + 020h]
pop ecx
rep movsd
jne short loc_783238
mov eax, dword ptr [ebx + 018h]
test eax, eax
je short loc_783238
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 4]
loc_783238:
cmp dword ptr [ebx + 010h], 4
jne short loc_78324e
mov eax, dword ptr [ebx + 018h]
test eax, eax
je short loc_78324e
push eax
call near ptr sub_781f55
mov dword ptr [ebx + 018h], eax
loc_78324e:
pop edi
pop esi
mov eax, ebx
pop ebx
ret 8
.text ends
end
