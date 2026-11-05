.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexBeStill@@6B@:byte
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern _eh_handler_5f6da0:near
public _ZNK39CPedGroupDefaultTaskAllocatorStandStill20AllocateDefaultTasksEP9CPedGroupP4CPed
public loc_5f6dd0
public loc_5f6dde
public loc_5f6e09
public loc_5f6e0b
public loc_5f6e16
public loc_5f6e3a
public loc_5f6e65
public loc_5f6e67
public loc_5f6e71
.text segment byte public use32 'CODE'
_ZNK39CPedGroupDefaultTaskAllocatorStandStill20AllocateDefaultTasksEP9CPedGroupP4CPed:
push -1
push offset _eh_handler_5f6da0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
mov ebx, dword ptr [esp + 01Ch]
push esi
push edi
mov edi, dword ptr [esp + 020h]
add edi, 021Ch
mov dword ptr [esp + 0Ch], 7
nop
loc_5f6dd0:
mov eax, dword ptr [edi]
test eax, eax
je short loc_5f6e16
test ebx, ebx
je short loc_5f6dde
cmp eax, ebx
jne short loc_5f6e16
loc_5f6dde:
push 0Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 024h], esi
test esi, esi
mov dword ptr [esp + 018h], 0
je short loc_5f6e09
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset ??_7CTaskComplexBeStill@@6B@
jmp short loc_5f6e0b
loc_5f6e09:
xor esi, esi
loc_5f6e0b:
mov dword ptr [esp + 018h], 0FFFFFFFFh
mov dword ptr [edi + 4], esi
loc_5f6e16:
mov eax, dword ptr [esp + 0Ch]
add edi, 014h
dec eax
mov dword ptr [esp + 0Ch], eax
jne short loc_5f6dd0
mov eax, dword ptr [esp + 020h]
mov eax, dword ptr [eax + 02A8h]
test eax, eax
je short loc_5f6e71
test ebx, ebx
je short loc_5f6e3a
cmp eax, ebx
jne short loc_5f6e71
loc_5f6e3a:
push 0Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 024h], esi
test esi, esi
mov dword ptr [esp + 018h], 1
je short loc_5f6e65
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset ??_7CTaskComplexBeStill@@6B@
jmp short loc_5f6e67
loc_5f6e65:
xor esi, esi
loc_5f6e67:
mov ecx, dword ptr [esp + 020h]
mov dword ptr [ecx + 02ACh], esi
loc_5f6e71:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
