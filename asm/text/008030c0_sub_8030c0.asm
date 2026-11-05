.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern sub_803210:near
extern sub_80e9b0:near
extern unk_c9a65c:byte
public sub_8030c0
public loc_8030fa
public loc_803136
public loc_803148
public loc_8031bb
public loc_8031c3
public loc_8031e2
public loc_8031ea
public loc_803205
.text segment byte public use32 'CODE'
sub_8030c0:
push ecx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
push ebx
push ebp
push esi
mov esi, dword ptr [ecx + eax*1 + 4]
push edi
mov edi, dword ptr [esp + 018h]
push edi
call near ptr sub_80e9b0
add esp, 4
test eax, eax
jne near ptr loc_8031c3
test esi, esi
je near ptr loc_8031c3
cmp byte ptr [esi], 0
je near ptr loc_8031c3
loc_8030fa:
cmp byte ptr [esi], 0
je near ptr loc_803205
mov edx, dword ptr ds:[_RwEngineInstance]
push 03Bh
push esi
call dword ptr [edx + 010Ch]
mov eax, dword ptr ds:[_RwEngineInstance]
push 03Bh
push esi
call dword ptr [eax + 010Ch]
add esp, 010h
mov dword ptr [esp + 010h], eax
test eax, eax
je short loc_803136
mov ebp, eax
sub ebp, esi
inc eax
mov dword ptr [esp + 010h], eax
jmp short loc_803148
loc_803136:
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [ecx + 0120h]
add esp, 4
mov ebp, eax
loc_803148:
mov edx, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [edx + 0120h]
mov edi, dword ptr [esp + 020h]
add eax, ebp
add eax, edi
push eax
call near ptr sub_803210
mov ebx, eax
add esp, 8
test ebx, ebx
je short loc_8031e2
mov ecx, ebp
mov edi, ebx
mov eax, ecx
add ebp, ebx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov esi, dword ptr [esp + 018h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
push ebp
call dword ptr [ecx + 0F8h]
mov edx, dword ptr [esp + 02Ch]
push edx
push ebx
call dword ptr [esp + 030h]
add esp, 010h
test eax, eax
je short loc_8031bb
mov esi, dword ptr [esp + 010h]
mov edi, dword ptr [esp + 018h]
test esi, esi
jne near ptr loc_8030fa
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_8031bb:
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_8031c3:
mov eax, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [eax + 0120h]
add eax, dword ptr [esp + 020h]
push eax
call near ptr sub_803210
mov esi, eax
add esp, 8
test esi, esi
jne short loc_8031ea
loc_8031e2:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
pop ecx
ret
loc_8031ea:
mov ecx, dword ptr ds:[_RwEngineInstance]
push edi
push esi
call dword ptr [ecx + 0F8h]
mov edx, dword ptr [esp + 02Ch]
push edx
push esi
call dword ptr [esp + 030h]
add esp, 010h
loc_803205:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h
.text ends
end
