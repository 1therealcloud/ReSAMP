.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86EAAC__constructor:near
extern CTask_86EADC__constructor:near
extern _ZN13CCarEnterExit35ComputeTargetDoorToEnterAsPassengerERK8CVehiclei:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN5CTasknwEj:near
extern _eh_handler_5f6fc0:near
public _ZNK43CPedGroupDefaultTaskAllocatorSitInLeaderCar20AllocateDefaultTasksEP9CPedGroupP4CPed
public loc_5f7019
public loc_5f7045
public loc_5f7047
public loc_5f707b
public loc_5f707d
public loc_5f709f
public loc_5f70a7
public loc_5f70b3
public loc_5f70e0
public loc_5f7121
public loc_5f7123
public loc_5f7152
public loc_5f7154
public loc_5f718b
public loc_5f718d
public loc_5f71ac
public loc_5f71b1
public loc_5f71bd
public loc_5f71c6
public loc_5f71e4
public loc_5f71e5
.text segment byte public use32 'CODE'
_ZNK43CPedGroupDefaultTaskAllocatorSitInLeaderCar20AllocateDefaultTasksEP9CPedGroupP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5f6fc0
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push esi
push edi
mov edi, dword ptr [esp + 028h]
mov eax, dword ptr [edi + 028h]
xor esi, esi
cmp eax, esi
je near ptr loc_5f71e5
push ebx
mov ebx, dword ptr [eax + 058Ch]
cmp ebx, esi
je near ptr loc_5f71e4
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
cmp eax, esi
mov dword ptr [esp + 024h], esi
je short loc_5f7019
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov esi, eax
loc_5f7019:
push ebp
or ebp, 0FFFFFFFFh
push 050h
mov dword ptr [esp + 02Ch], ebp
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 1
je short loc_5f7045
push ebx
mov ecx, eax
call near ptr CTask_86EAAC__constructor
jmp short loc_5f7047
loc_5f7045:
xor eax, eax
loc_5f7047:
push eax
mov ecx, esi
mov dword ptr [esp + 02Ch], ebp
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 2
je short loc_5f707b
push 0
push 0
push ebx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
jmp short loc_5f707d
loc_5f707b:
xor eax, eax
loc_5f707d:
push eax
mov ecx, esi
mov dword ptr [esp + 02Ch], ebp
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov eax, dword ptr [edi + 02A8h]
test eax, eax
je short loc_5f70a7
mov ecx, dword ptr [esp + 034h]
test ecx, ecx
je short loc_5f709f
cmp eax, ecx
jne short loc_5f70a7
loc_5f709f:
mov dword ptr [edi + 02ACh], esi
jmp short loc_5f70b3
loc_5f70a7:
test esi, esi
je short loc_5f70b3
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_5f70b3:
movzx ecx, byte ptr [ebx + 0488h]
xor eax, eax
lea ebp, [edi + 021Ch]
add edi, 0Ch
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 014h], 7
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5f70e0:
cmp dword ptr [edi], 0
je near ptr loc_5f71c6
cmp eax, dword ptr [esp + 018h]
jge near ptr loc_5f71c6
push eax
push ebx
call near ptr _ZN13CCarEnterExit35ComputeTargetDoorToEnterAsPassengerERK8CVehiclei
push 040h
mov edi, eax
call near ptr _ZN5CTasknwEj
add esp, 0Ch
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 028h], 3
je short loc_5f7121
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov esi, eax
jmp short loc_5f7123
loc_5f7121:
xor esi, esi
loc_5f7123:
push 050h
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 028h], 4
je short loc_5f7152
push 0
push edi
push ebx
mov ecx, eax
call near ptr CTask_86EADC__constructor
jmp short loc_5f7154
loc_5f7152:
xor eax, eax
loc_5f7154:
or edi, 0FFFFFFFFh
push eax
mov ecx, esi
mov dword ptr [esp + 02Ch], edi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 028h], 5
je short loc_5f718b
push 0
push 0
push ebx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
jmp short loc_5f718d
loc_5f718b:
xor eax, eax
loc_5f718d:
push eax
mov ecx, esi
mov dword ptr [esp + 02Ch], edi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov eax, dword ptr [ebp]
test eax, eax
je short loc_5f71b1
mov ecx, dword ptr [esp + 034h]
test ecx, ecx
je short loc_5f71ac
cmp eax, ecx
jne short loc_5f71b1
loc_5f71ac:
mov dword ptr [ebp + 4], esi
jmp short loc_5f71bd
loc_5f71b1:
test esi, esi
je short loc_5f71bd
mov edx, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [edx]
loc_5f71bd:
mov eax, dword ptr [esp + 030h]
inc eax
mov dword ptr [esp + 030h], eax
loc_5f71c6:
mov edi, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
add edi, 4
add ebp, 014h
dec ecx
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 014h], ecx
jne near ptr loc_5f70e0
pop ebp
loc_5f71e4:
pop ebx
loc_5f71e5:
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
