.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexDriveFireTruck__ctor:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN5CTasknwEj:near
extern _ZN8CVehicle11SetUpDriverEibb:near
extern _ZN8CVehicle14SetupPassengerEiibb:near
extern _eh_handler_41c600:near
public sub_41c600
public loc_41c667
public loc_41c669
public loc_41c6a7
public loc_41c6a9
public loc_41c6e8
public loc_41c6ea
public loc_41c728
public loc_41c72a
.text segment byte public use32 'CODE'
sub_41c600:
push -1
push offset _eh_handler_41c600
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 020h]
push edi
push 0
push 0
or ebp, 0FFFFFFFFh
push ebp
mov ecx, esi
call near ptr _ZN8CVehicle11SetUpDriverEibb
push 0
push 0
push ebp
push 0
mov ecx, esi
mov edi, eax
call near ptr _ZN8CVehicle14SetupPassengerEiibb
push 060h
mov ebx, eax
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je short loc_41c667
push 0
push 0
push esi
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
jmp short loc_41c669
loc_41c667:
xor eax, eax
loc_41c669:
mov ecx, dword ptr [edi + 047Ch]
push 0
push 4
push eax
add ecx, 4
mov dword ptr [esp + 028h], ebp
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 1
je short loc_41c6a7
push 1
push ebx
push esi
mov ecx, eax
call near ptr CTaskComplexDriveFireTruck__ctor
jmp short loc_41c6a9
loc_41c6a7:
xor eax, eax
loc_41c6a9:
mov ecx, dword ptr [edi + 047Ch]
push 0
push 3
push eax
add ecx, 4
mov dword ptr [esp + 028h], ebp
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 2
je short loc_41c6e8
push 0
push 0
push esi
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
jmp short loc_41c6ea
loc_41c6e8:
xor eax, eax
loc_41c6ea:
mov ecx, dword ptr [ebx + 047Ch]
push 0
push 4
push eax
add ecx, 4
mov dword ptr [esp + 028h], ebp
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 3
je short loc_41c728
push 0
push edi
push esi
mov ecx, eax
call near ptr CTaskComplexDriveFireTruck__ctor
jmp short loc_41c72a
loc_41c728:
xor eax, eax
loc_41c72a:
mov ecx, dword ptr [ebx + 047Ch]
push 0
push 3
push eax
add ecx, 4
mov dword ptr [esp + 028h], ebp
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
mov ecx, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
