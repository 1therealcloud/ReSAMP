.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN15CTaskSimpleDuck14SetControlTypeEh:near
extern _ZN15CTaskSimpleDuck23AbortBecauseOfOtherDuckEP4CPed:near
extern _ZN15CTaskSimpleDuckC2Ehts:near
extern _ZN17CTaskSimpleUseGun9ClearAnimEP4CPed:near
extern _ZN5CTasknwEj:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
extern _eh_handler_62f6e0:near
public _ZN21CTaskSimpleDuckToggle10ProcessPedEP4CPed
public loc_62f709
public loc_62f738
public loc_62f749
public loc_62f789
public loc_62f7aa
public loc_62f7d3
public loc_62f7d5
public loc_62f7ee
public loc_62f819
public loc_62f839
public loc_62f891
public loc_62f893
public loc_62f8ac
.text segment byte public use32 'CODE'
_ZN21CTaskSimpleDuckToggle10ProcessPedEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_62f6e0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, ecx
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_62f709
cmp eax, -1
jne short loc_62f738
loc_62f709:
mov ecx, dword ptr [esi + 047Ch]
push 0
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
test eax, eax
je short loc_62f738
mov ecx, dword ptr [esi + 047Ch]
push 0
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
mov edx, dword ptr [eax]
push 0
push 0
push esi
mov ecx, eax
call dword ptr [edx + 018h]
jmp near ptr loc_62f7ee
loc_62f738:
mov edi, dword ptr [edi + 8]
cmp edi, 1
je short loc_62f749
cmp edi, -1
jne near ptr loc_62f8ac
loc_62f749:
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
xor edi, edi
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
test eax, eax
je short loc_62f789
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 019Fh
jne short loc_62f789
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edi, eax
loc_62f789:
mov ecx, dword ptr [esi + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
test eax, eax
jne short loc_62f819
test edi, edi
je short loc_62f7aa
mov eax, dword ptr [edi]
push 0
push 1
push esi
mov ecx, edi
call dword ptr [eax + 018h]
loc_62f7aa:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_62f7d3
push -1
push 0
push 4
mov ecx, eax
call near ptr _ZN15CTaskSimpleDuckC2Ehts
jmp short loc_62f7d5
loc_62f7d3:
xor eax, eax
loc_62f7d5:
mov ecx, dword ptr [esi + 047Ch]
push 1
push eax
add ecx, 4
mov dword ptr [esp + 018h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
loc_62f7ee:
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
je near ptr loc_62f8ac
mov ecx, dword ptr [esi + 047Ch]
push esi
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
mov ecx, eax
call near ptr _ZN17CTaskSimpleUseGun9ClearAnimEP4CPed
jmp near ptr loc_62f8ac
loc_62f819:
mov ecx, dword ptr [esi + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
mov al, byte ptr [eax + 024h]
cmp al, 4
je short loc_62f8ac
test edi, edi
je short loc_62f839
push esi
mov ecx, edi
call near ptr _ZN15CTaskSimpleDuck23AbortBecauseOfOtherDuckEP4CPed
loc_62f839:
mov ecx, dword ptr [esi + 047Ch]
push 4
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
mov ecx, eax
call near ptr _ZN15CTaskSimpleDuck14SetControlTypeEh
test al, al
jne short loc_62f8ac
mov ecx, dword ptr [esi + 047Ch]
push esi
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
mov ecx, eax
call near ptr _ZN15CTaskSimpleDuck23AbortBecauseOfOtherDuckEP4CPed
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_62f891
push -1
push 0
push 4
mov ecx, eax
call near ptr _ZN15CTaskSimpleDuckC2Ehts
jmp short loc_62f893
loc_62f891:
xor eax, eax
loc_62f893:
mov ecx, dword ptr [esi + 047Ch]
push 1
push eax
add ecx, 4
mov dword ptr [esp + 018h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
loc_62f8ac:
mov ecx, dword ptr [esp + 8]
pop edi
mov al, 1
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
