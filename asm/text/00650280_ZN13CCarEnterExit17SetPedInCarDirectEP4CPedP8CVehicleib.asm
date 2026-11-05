.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexCarDrive@@QAE@PAVCVehicle@@@Z:near
extern CTaskSimpleCarSetPedInVehicle__ctor:near
extern CTaskSimpleCarSetPedInVehicle__dtor:near
extern CTaskSimpleCarSetPedInVehicle__m1C:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN13CAcquaintance17SetAsAcquaintanceEij:near
extern _ZN26CTaskComplexCarDriveWanderC2EP8CVehicleif:near
extern _ZN30CTaskSimpleCarSetPedInAsDriver10ProcessPedEP4CPed:near
extern _ZN30CTaskSimpleCarSetPedInAsDriverC2EP8CVehicleP28CTaskUtilityLineUpPedWithCar:near
extern _ZN30CTaskSimpleCarSetPedInAsDriverD2Ev:near
extern _ZN5CTasknwEj:near
extern _ZN8CPedType10GetPedFlagEi:near
extern _eh_handler_650280:near
extern sub_64f1e0:near
public _ZN13CCarEnterExit17SetPedInCarDirectEP4CPedP8CVehicleib
public loc_65030d
public loc_65030f
public loc_65034f
public loc_6503b2
public loc_6503b4
public loc_6503d0
public loc_650400
public loc_650436
public loc_650441
public loc_65046e
public loc_650494
public loc_65049b
.text segment byte public use32 'CODE'
_ZN13CCarEnterExit17SetPedInCarDirectEP4CPedP8CVehicleib:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_650280
push eax
mov al, byte ptr [esp + 01Ch]
mov dword ptr fs:[0], esp
sub esp, 040h
test al, al
push esi
mov esi, dword ptr [esp + 058h]
push edi
je near ptr loc_65034f
push 0
push esi
lea ecx, [esp + 014h]
call near ptr _ZN30CTaskSimpleCarSetPedInAsDriverC2EP8CVehicleP28CTaskUtilityLineUpPedWithCar
mov edi, dword ptr [esp + 058h]
push edi
lea ecx, [esp + 010h]
mov dword ptr [esp + 054h], 0
mov byte ptr [esp + 028h], 1
call near ptr _ZN30CTaskSimpleCarSetPedInAsDriver10ProcessPedEP4CPed
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov byte ptr [esp + 050h], 1
je short loc_65030d
movzx ecx, byte ptr [esi + 03D0h]
movsx edx, byte ptr [esi + 03B9h]
mov dword ptr [esp + 064h], ecx
push ecx
fild dword ptr [esp + 068h]
mov ecx, eax
fstp dword ptr [esp]
push edx
push esi
call near ptr _ZN26CTaskComplexCarDriveWanderC2EP8CVehicleif
jmp short loc_65030f
loc_65030d:
xor eax, eax
loc_65030f:
push 0
mov byte ptr [eax + 01Ch], 1
mov ecx, dword ptr [edi + 047Ch]
push 3
push eax
add ecx, 4
mov byte ptr [esp + 05Ch], 0
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 050h], 0FFFFFFFFh
call near ptr _ZN30CTaskSimpleCarSetPedInAsDriverD2Ev
pop edi
mov al, 1
pop esi
mov ecx, dword ptr [esp + 040h]
mov dword ptr fs:[0], ecx
add esp, 04Ch
ret
loc_65034f:
mov edx, dword ptr [esp + 060h]
push ebx
push edx
push esi
call near ptr sub_64f1e0
add esp, 8
push 0
push edx
push esi
lea ecx, [esp + 038h]
mov ebx, eax
call near ptr CTaskSimpleCarSetPedInVehicle__ctor
mov edi, dword ptr [esp + 05Ch]
push edi
lea ecx, [esp + 030h]
mov dword ptr [esp + 058h], 2
mov byte ptr [esp + 04Ch], 1
call near ptr CTaskSimpleCarSetPedInVehicle__m1C
cmp dword ptr [esi + 0590h], 9
jne short loc_6503d0
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 068h], eax
test eax, eax
mov byte ptr [esp + 054h], 3
je short loc_6503b2
push esi
mov ecx, eax
call near ptr ??0CTaskComplexCarDrive@@QAE@PAVCVehicle@@@Z
jmp short loc_6503b4
loc_6503b2:
xor eax, eax
loc_6503b4:
push 0
mov byte ptr [eax + 01Ch], 0
mov ecx, dword ptr [edi + 047Ch]
push 3
push eax
add ecx, 4
mov byte ptr [esp + 060h], 2
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
loc_6503d0:
mov eax, dword ptr [esi + 0460h]
test eax, eax
je short loc_650400
cmp byte ptr [edi + 0484h], 2
je short loc_650400
mov eax, dword ptr [eax + 0598h]
push eax
call near ptr _ZN8CPedType10GetPedFlagEi
add esp, 4
push eax
push 0
lea ecx, [edi + 04E0h]
call near ptr _ZN13CAcquaintance17SetAsAcquaintanceEij
loc_650400:
mov eax, dword ptr [esi + 0460h]
test eax, eax
je short loc_650436
cmp byte ptr [eax + 0484h], 2
je short loc_650436
mov eax, dword ptr [edi + 0598h]
push eax
call near ptr _ZN8CPedType10GetPedFlagEi
mov ecx, dword ptr [esi + 0460h]
add esp, 4
push eax
push 0
add ecx, 04E0h
call near ptr _ZN13CAcquaintance17SetAsAcquaintanceEij
loc_650436:
test ebx, ebx
jle short loc_65049b
push ebp
lea ebp, [esi + 0464h]
loc_650441:
mov esi, dword ptr [ebp]
test esi, esi
je short loc_650494
cmp byte ptr [edi + 0484h], 2
je short loc_65046e
mov eax, dword ptr [esi + 0598h]
push eax
call near ptr _ZN8CPedType10GetPedFlagEi
add esp, 4
push eax
push 0
lea ecx, [edi + 04E0h]
call near ptr _ZN13CAcquaintance17SetAsAcquaintanceEij
loc_65046e:
cmp byte ptr [esi + 0484h], 2
je short loc_650494
mov eax, dword ptr [edi + 0598h]
push eax
call near ptr _ZN8CPedType10GetPedFlagEi
add esp, 4
push eax
push 0
lea ecx, [esi + 04E0h]
call near ptr _ZN13CAcquaintance17SetAsAcquaintanceEij
loc_650494:
add ebp, 4
dec ebx
jne short loc_650441
pop ebp
loc_65049b:
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 054h], 0FFFFFFFFh
call near ptr CTaskSimpleCarSetPedInVehicle__dtor
mov ecx, dword ptr [esp + 04Ch]
pop ebx
pop edi
mov al, 1
pop esi
mov dword ptr fs:[0], ecx
add esp, 04Ch
ret
.text ends
end
