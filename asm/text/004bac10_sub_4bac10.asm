.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleeEntity__ctor:near
extern _Z13FindPlayerPedi:near
extern _ZN15CTaskSimpleDuckC2Ehts:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4bac10:near
extern unk_86f674:byte
extern unk_86f678:byte
extern unk_c18cec:byte
extern unk_c18cf0:byte
public sub_4bac10
public loc_4bac83
public loc_4bac9d
public loc_4bacea
public loc_4bad2b
public loc_4bad2d
public loc_4bad30
.text segment byte public use32 'CODE'
sub_4bac10:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4bac10
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
movsx eax, word ptr [eax + 0Eh]
cmp eax, 038Fh
push esi
push edi
mov edi, ecx
jg near ptr loc_4bacea
je short loc_4bac9d
cmp eax, 0C8h
je short loc_4bac83
cmp eax, 01ABh
jne near ptr loc_4bad30
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 2
je near ptr loc_4bad2b
push -1
push 0E0FFh
push 0
mov ecx, eax
call near ptr _ZN15CTaskSimpleDuckC2Ehts
jmp near ptr loc_4bad2d
loc_4bac83:
mov dword ptr [edi + 024h], 0
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 0Ch
loc_4bac9d:
push 040h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 0
je short loc_4bad2b
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
mov eax, dword ptr ds:[unk_86f674]
push ecx
mov ecx, dword ptr ds:[unk_c18cec]
push edx
push eax
push ecx
push 0
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
mov ecx, esi
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp short loc_4bad2d
loc_4bacea:
cmp eax, 03E8h
jne short loc_4bad30
push 038h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 1
je short loc_4bad2b
push 1
push 0
push 0
push 0
push -1
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
mov ecx, esi
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp short loc_4bad2d
loc_4bad2b:
xor eax, eax
loc_4bad2d:
mov dword ptr [edi + 024h], eax
loc_4bad30:
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
