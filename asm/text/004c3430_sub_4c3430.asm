.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleeEntity__ctor:near
extern _ZN24CTaskComplexKillCriminalC2EP4CPedb:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN5CTasknwEj:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_4c3430:near
extern sub_4bc3e0:near
extern unk_86f674:byte
extern unk_86f678:byte
extern unk_c18cec:byte
extern unk_c18cf0:byte
public sub_4c3430
public loc_4c34a5
public loc_4c34e0
public loc_4c34fb
public loc_4c354a
public loc_4c3560
public loc_4c358c
public loc_4c35cc
public loc_4c35ce
public loc_4c35d1
.text segment byte public use32 'CODE'
sub_4c3430:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4c3430
push eax
mov dword ptr fs:[0], esp
push ebp
push esi
mov ebp, ecx
mov ecx, dword ptr [esp + 018h]
push edi
mov edi, dword ptr [ecx + 014h]
test edi, edi
je near ptr loc_4c35d1
movsx eax, word ptr [ecx + 0Eh]
cmp eax, 03E8h
mov esi, dword ptr [edi + 0460h]
jg near ptr loc_4c358c
je near ptr loc_4c34fb
cmp eax, 0C8h
je short loc_4c34e0
cmp eax, 038Fh
jne near ptr loc_4c35d1
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
test esi, esi
mov dword ptr [esp + 01Ch], eax
je short loc_4c34a5
mov dword ptr [esp + 014h], 3
jmp near ptr loc_4c3560
loc_4c34a5:
test eax, eax
mov dword ptr [esp + 014h], 4
je near ptr loc_4c35cc
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
mov edx, dword ptr ds:[unk_c18cec]
push ecx
push edx
push 0
push edi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp near ptr loc_4c35ce
loc_4c34e0:
mov dword ptr [ebp + 024h], 0
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
add esp, 0Ch
ret 0Ch
loc_4c34fb:
test esi, esi
je near ptr loc_4c35d1
mov eax, dword ptr [ebp]
push ecx
push esi
push eax
call near ptr sub_4bc3e0
add esp, 0Ch
test al, al
je short loc_4c354a
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je near ptr loc_4c35cc
push 1
push 0
push 0
push 0
push -1
push esi
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp near ptr loc_4c35ce
loc_4c354a:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 014h], 1
loc_4c3560:
test eax, eax
je short loc_4c35cc
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
mov edx, dword ptr ds:[unk_c18cec]
push ecx
push edx
push 0
push esi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp short loc_4c35ce
loc_4c358c:
cmp eax, 0451h
jne short loc_4c35d1
test esi, esi
je short loc_4c35d1
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_4c34e0
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 2
je short loc_4c35cc
push 0
push esi
mov ecx, eax
call near ptr _ZN24CTaskComplexKillCriminalC2EP4CPedb
jmp short loc_4c35ce
loc_4c35cc:
xor eax, eax
loc_4c35ce:
mov dword ptr [ebp + 024h], eax
loc_4c35d1:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebp
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
