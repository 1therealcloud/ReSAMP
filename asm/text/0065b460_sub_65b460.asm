.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern CTaskSimpleTired__ctor:near
extern CTask_858EB0__constructor:near
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_65b460:near
extern unk_86fc78:byte
extern unk_86fc84:byte
extern unk_86fc88:byte
public sub_65b460
public loc_65b4e1
public loc_65b506
public loc_65b508
public loc_65b541
public loc_65b543
public loc_65b57b
public loc_65b57d
public loc_65b5a1
public loc_65b5e5
public loc_65b5f5
public loc_65b5f7
public loc_65b609
.text segment byte public use32 'CODE'
sub_65b460:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_65b460
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 0384h
jg near ptr loc_65b5e5
je near ptr loc_65b5a1
cmp ecx, 0F4h
je short loc_65b4e1
cmp ecx, 02CAh
jne near ptr loc_65b5f7
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je near ptr loc_65b5f5
push 0
push 1
push 0
mov ecx, eax
call near ptr CTask_858EB0__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_65b4e1:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 3
je short loc_65b506
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov esi, eax
jmp short loc_65b508
loc_65b506:
xor esi, esi
loc_65b508:
push 020h
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 4
je short loc_65b541
push 0
push 040800000h
push 0A5h
push 0
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
jmp short loc_65b543
loc_65b541:
xor eax, eax
loc_65b543:
push eax
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 5
je short loc_65b57b
push 07D0h
mov ecx, eax
call near ptr CTaskSimpleTired__ctor
jmp short loc_65b57d
loc_65b57b:
xor eax, eax
loc_65b57d:
push eax
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov eax, esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_65b5a1:
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je short loc_65b5f5
mov ecx, dword ptr ds:[unk_86fc78]
push 0
push 0
push ecx
add esi, 018h
push esi
push 7
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_65b5e5:
cmp ecx, 0387h
je short loc_65b609
cmp ecx, 0516h
jne short loc_65b5f7
loc_65b5f5:
xor eax, eax
loc_65b5f7:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_65b609:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 2
je short loc_65b5f5
mov edx, dword ptr ds:[unk_86fc88]
mov ecx, dword ptr ds:[unk_86fc84]
push 0
push 0
push edx
push ecx
add esi, 018h
push esi
push 7
mov ecx, eax
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
