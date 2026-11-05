.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleeEntity__ctor:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4bc050:near
extern unk_86f674:byte
extern unk_86f678:byte
extern unk_c18cec:byte
extern unk_c18cf0:byte
public sub_4bc050
public loc_4bc0db
public loc_4bc0dd
public loc_4bc0f3
public loc_4bc135
public loc_4bc13c
.text segment byte public use32 'CODE'
sub_4bc050:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4bc050
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
push esi
mov esi, dword ptr [eax + 014h]
test esi, esi
push edi
mov edi, ecx
movsx ecx, word ptr [eax + 0Eh]
je near ptr loc_4bc13c
mov eax, ecx
sub eax, 0C8h
je near ptr loc_4bc135
sub eax, 02C7h
je short loc_4bc0f3
sub eax, 059h
jne near ptr loc_4bc13c
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_4bc0db
push 1
push 0
push 0
push 0
push -1
push esi
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
mov dword ptr [edi + 024h], eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 0Ch
loc_4bc0db:
xor eax, eax
loc_4bc0dd:
mov dword ptr [edi + 024h], eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 0Ch
loc_4bc0f3:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4bc0db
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
jmp short loc_4bc0dd
loc_4bc135:
mov dword ptr [edi + 024h], 0
loc_4bc13c:
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
db 090h
.text ends
end
