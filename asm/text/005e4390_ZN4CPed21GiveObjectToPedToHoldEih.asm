.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhhPKcS6_i:near
extern _ZN4CPed29GetEntityThatThisPedIsHoldingEv:near
extern _ZN5CTasknwEj:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN7CObjectC2Eib:near
extern _ZN7CObjectnwEj:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _eh_handler_5e4390:near
extern sub_5e0360:near
public _ZN4CPed21GiveObjectToPedToHoldEih
public loc_5e43e2
public loc_5e4400
public loc_5e442f
public loc_5e4431
public loc_5e4444
public loc_5e4447
public loc_5e4467
public loc_5e4470
public loc_5e44c4
public loc_5e44c6
.text segment byte public use32 'CODE'
_ZN4CPed21GiveObjectToPedToHoldEih:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5e4390
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push ebx
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 047Ch]
push 0133h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
mov ecx, edi
mov esi, eax
xor bl, bl
call near ptr _ZN4CPed29GetEntityThatThisPedIsHoldingEv
test eax, eax
je short loc_5e43e2
mov al, byte ptr [esp + 02Ch]
test al, al
je short loc_5e43e2
push 1
mov ecx, edi
call near ptr sub_5e0360
mov bl, 1
loc_5e43e2:
test esi, esi
je short loc_5e4400
test bl, bl
jne short loc_5e4400
pop edi
pop esi
xor eax, eax
pop ebx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_5e4400:
push 017Ch
call near ptr _ZN7CObjectnwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 020h], 0
je short loc_5e442f
mov ecx, dword ptr [esp + 028h]
push 0
push ecx
mov ecx, eax
call near ptr _ZN7CObjectC2Eib
mov esi, eax
jmp short loc_5e4431
loc_5e442f:
xor esi, esi
loc_5e4431:
mov eax, dword ptr [edi + 014h]
or ebx, 0FFFFFFFFh
test eax, eax
mov dword ptr [esp + 020h], ebx
je short loc_5e4444
add eax, 030h
jmp short loc_5e4447
loc_5e4444:
lea eax, [edi + 4]
loc_5e4447:
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5e4467
fstp dword ptr [eax + 030h]
mov edx, dword ptr [esi + 014h]
fstp dword ptr [edx + 034h]
mov eax, dword ptr [esi + 014h]
fstp dword ptr [eax + 038h]
jmp short loc_5e4470
loc_5e4467:
fstp dword ptr [esi + 4]
fstp dword ptr [esi + 8]
fstp dword ptr [esi + 0Ch]
loc_5e4470:
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
push 03Ch
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
call near ptr _ZN5CTasknwEj
add esp, 8
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 020h], 1
je short loc_5e44c4
push 1
push 0
push 0BFh
push 010h
push 6
lea ecx, [esp + 020h]
push ecx
push esi
mov ecx, eax
call near ptr _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhhPKcS6_i
jmp short loc_5e44c6
loc_5e44c4:
xor eax, eax
loc_5e44c6:
mov ecx, dword ptr [edi + 047Ch]
push 4
push eax
add ecx, 4
mov dword ptr [esp + 028h], ebx
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
mov ecx, dword ptr [esp + 018h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
