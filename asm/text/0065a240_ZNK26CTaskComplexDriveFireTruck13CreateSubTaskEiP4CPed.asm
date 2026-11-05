.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN24CTaskComplexDriveToPointC2EP8CVehicleRK7CVectorfiifi:near
extern _ZN26CTaskComplexCarDriveWanderC2EP8CVehicleif:near
extern _ZN5CTasknwEj:near
extern _ZTV26CTaskComplexUseWaterCannon:byte
extern _eh_handler_65a240:near
public _ZNK26CTaskComplexDriveFireTruck13CreateSubTaskEiP4CPed
public loc_65a2c2
public loc_65a30a
public loc_65a359
public loc_65a369
public loc_65a36b
public loc_65a37e
.text segment byte public use32 'CODE'
_ZNK26CTaskComplexDriveFireTruck13CreateSubTaskEiP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_65a240
push eax
mov dword ptr fs:[0], esp
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [esp + 018h]
xor eax, eax
cmp ecx, 02C6h
jg near ptr loc_65a359
je near ptr loc_65a30a
cmp ecx, 06Dh
je short loc_65a2c2
cmp ecx, 02C5h
jne near ptr loc_65a36b
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je near ptr loc_65a369
mov ecx, dword ptr [edi + 0Ch]
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_65a2c2:
push 010h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 3
je near ptr loc_65a369
mov edi, dword ptr [edi + 018h]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset _ZTV26CTaskComplexUseWaterCannon
mov dword ptr [esi + 0Ch], edi
mov eax, esi
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_65a30a:
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_65a369
mov edx, dword ptr [edi + 018h]
mov ecx, dword ptr [edi + 0Ch]
push 2
push 041C80000h
push -1
push 0
push 041F00000h
add edx, 4
push edx
push ecx
mov ecx, eax
call near ptr _ZN24CTaskComplexDriveToPointC2EP8CVehicleRK7CVectorfiifi
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_65a359:
cmp ecx, 02C7h
je short loc_65a37e
cmp ecx, 0516h
jne short loc_65a36b
loc_65a369:
xor eax, eax
loc_65a36b:
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_65a37e:
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 2
je short loc_65a369
mov edx, dword ptr [edi + 0Ch]
push 041200000h
push 0
push edx
mov ecx, eax
call near ptr _ZN26CTaskComplexCarDriveWanderC2EP8CVehicleif
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h
.text ends
end
