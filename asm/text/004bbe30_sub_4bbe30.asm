.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleDuckC2Ehts:near
extern _ZN5CTasknwEj:near
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
extern _eh_handler_4bbe30:near
extern random:near
extern sub_692390:near
public sub_4bbe30
public loc_4bbe8c
public loc_4bbe91
public loc_4bbe94
public loc_4bbea8
public loc_4bbee5
public loc_4bbf35
.text segment byte public use32 'CODE'
sub_4bbe30:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4bbe30
push eax
mov dword ptr fs:[0], esp
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [ecx]
push edi
movsx edi, word ptr [ecx + 0Eh]
call dword ptr [eax + 028h]
xor ebp, ebp
cmp eax, ebp
je short loc_4bbe94
sub edi, 0C8h
je short loc_4bbe91
sub edi, 06Fh
jne short loc_4bbe94
mov edi, dword ptr [esp + 024h]
cmp edi, ebp
je short loc_4bbea8
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 010h]
cmp eax, 019Fh
jne short loc_4bbea8
cmp word ptr [edi + 0Eh], -1
jle short loc_4bbea8
mov eax, dword ptr [esi]
push eax
mov ecx, edi
loc_4bbe8c:
call near ptr sub_692390
loc_4bbe91:
mov dword ptr [esi + 024h], ebp
loc_4bbe94:
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
add esp, 0Ch
ret 0Ch
loc_4bbea8:
mov ecx, dword ptr [esi]
mov ecx, dword ptr [ecx + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
test eax, eax
je short loc_4bbee5
mov edx, dword ptr [esi]
mov ecx, dword ptr [edx + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
cmp word ptr [eax + 0Eh], -1
jle short loc_4bbee5
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 047Ch]
push eax
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
mov ecx, eax
jmp short loc_4bbe8c
loc_4bbee5:
push 028h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 01Ch], edi
cmp edi, ebp
mov dword ptr [esp + 014h], ebp
je short loc_4bbf35
push 03E8h
push 01388h
push 0BB8h
call near ptr random
add esp, 8
push eax
push 1
mov ecx, edi
call near ptr _ZN15CTaskSimpleDuckC2Ehts
mov dword ptr [esi + 024h], eax
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
add esp, 0Ch
ret 0Ch
loc_4bbf35:
mov ecx, dword ptr [esp + 0Ch]
xor eax, eax
pop edi
mov dword ptr [esi + 024h], eax
pop esi
mov dword ptr fs:[0], ecx
pop ebp
add esp, 0Ch
ret 0Ch
db 090h,090h
.text ends
end
