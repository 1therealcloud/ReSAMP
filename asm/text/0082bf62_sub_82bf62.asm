.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_82aad4:near
extern sub_832b79:near
extern sub_8346e2:near
extern unk_8e31bc:byte
public sub_82bf62
public loc_82bfa5
public loc_82bfbe
public loc_82bfc3
public loc_82bfcd
public loc_82bfd3
.text segment byte public use32 'CODE'
sub_82bf62:
push ebp
mov ebp, esp
sub esp, 01Ch
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push ebx
push esi
push edi
xor esi, esi
push esi
push esi
push esi
push esi
push dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 4], eax
lea eax, [ebp - 8]
push eax
lea eax, [ebp - 01Ch]
push eax
xor edi, edi
call near ptr sub_8346e2
mov ebx, eax
add esp, 01Ch
test bl, 4
je short loc_82bfa5
mov edi, 0200h
mov dword ptr [ebp - 010h], esi
mov dword ptr [ebp - 0Ch], esi
jmp short loc_82bfd3
loc_82bfa5:
lea eax, [ebp - 010h]
push eax
lea eax, [ebp - 01Ch]
push eax
call near ptr sub_832b79
test bl, 2
pop ecx
pop ecx
jne short loc_82bfbe
cmp eax, 1
jne short loc_82bfc3
loc_82bfbe:
mov edi, 080h
loc_82bfc3:
test bl, 1
jne short loc_82bfcd
cmp eax, 2
jne short loc_82bfd3
loc_82bfcd:
or edi, 0100h
loc_82bfd3:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp - 8]
sub ecx, dword ptr [ebp + 0Ch]
mov dword ptr [eax], edi
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [ebp - 010h]
mov dword ptr [eax + 010h], ecx
mov ecx, dword ptr [ebp - 0Ch]
mov dword ptr [eax + 014h], ecx
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop edi
pop esi
pop ebx
call near ptr sub_82aad4
leave
ret
.text ends
end
