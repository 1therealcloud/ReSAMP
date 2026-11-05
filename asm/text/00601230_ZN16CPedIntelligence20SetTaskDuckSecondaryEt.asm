.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN15CTaskSimpleDuckC2Ehts:near
extern _ZN17CTaskSimpleUseGun9ClearAnimEP4CPed:near
extern _ZN5CTasknwEj:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _eh_handler_601230:near
public _ZN16CPedIntelligence20SetTaskDuckSecondaryEt
public loc_6012ad
public loc_6012af
public loc_6012b9
public loc_6012e5
public loc_6012e7
public loc_601359
public loc_60135b
public loc_601365
public loc_601378
.text segment byte public use32 'CODE'
_ZN16CPedIntelligence20SetTaskDuckSecondaryEt:
push -1
push offset _eh_handler_601230
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
mov edi, ecx
lea esi, [edi + 4]
push 1
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_6012b9
push 1
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 019Fh
jne short loc_6012b9
push 1
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_6012b9
push 1
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_6012ad
push 1
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 019Fh
jne short loc_6012ad
push 1
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
jmp short loc_6012af
loc_6012ad:
xor eax, eax
loc_6012af:
cmp byte ptr [eax + 024h], 4
je near ptr loc_601378
loc_6012b9:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_6012e5
mov ecx, dword ptr [esp + 01Ch]
push -1
push ecx
push 2
mov ecx, eax
call near ptr _ZN15CTaskSimpleDuckC2Ehts
jmp short loc_6012e7
loc_6012e5:
xor eax, eax
loc_6012e7:
push 1
push eax
mov ecx, esi
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_601365
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03F9h
jne short loc_601365
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_601365
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_601359
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03F9h
jne short loc_601359
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
jmp short loc_60135b
loc_601359:
xor eax, eax
loc_60135b:
mov ecx, dword ptr [edi]
push ecx
mov ecx, eax
call near ptr _ZN17CTaskSimpleUseGun9ClearAnimEP4CPed
loc_601365:
push 1
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ecx, dword ptr [edi]
mov edx, dword ptr [eax]
push ecx
mov ecx, eax
call dword ptr [edx + 01Ch]
loc_601378:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
