.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:near
extern _ZN5CTasknwEj:near
extern _eh_handler_682440:near
extern unk_86fc7c:byte
public CTask_870754__m34
public loc_682480
public loc_682482
public loc_6824c3
public loc_6824c5
public loc_682506
public loc_682537
public loc_682539
public loc_682576
public loc_682578
.text segment byte public use32 'CODE'
CTask_870754__m34:
push -1
push offset _eh_handler_682440
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push edi
push 040h
mov edi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 0Ch], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je short loc_682480
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov esi, eax
jmp short loc_682482
loc_682480:
xor esi, esi
loc_682482:
mov al, byte ptr [edi + 058h]
or ebx, 0FFFFFFFFh
test al, al
mov dword ptr [esp + 018h], ebx
push 028h
je short loc_682506
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 0Ch], eax
test eax, eax
mov dword ptr [esp + 018h], 1
je short loc_6824c3
mov ecx, dword ptr ds:[unk_86fc7c]
mov edx, dword ptr [edi + 038h]
push 03CA3D70Ah
push ecx
push edx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
jmp short loc_6824c5
loc_6824c3:
xor eax, eax
loc_6824c5:
push eax
mov ecx, esi
mov dword ptr [esp + 01Ch], ebx
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 0Ch], eax
test eax, eax
mov dword ptr [esp + 018h], 2
je near ptr loc_682576
push 0
push 040800000h
push 011Fh
push 034h
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
jmp short loc_682578
loc_682506:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 0Ch], eax
test eax, eax
mov dword ptr [esp + 018h], 3
je short loc_682537
mov ecx, dword ptr ds:[unk_86fc7c]
mov edx, dword ptr [edi + 038h]
push 03CA3D70Ah
push ecx
push edx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
jmp short loc_682539
loc_682537:
xor eax, eax
loc_682539:
push eax
mov ecx, esi
mov dword ptr [esp + 01Ch], ebx
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 0Ch], eax
test eax, eax
mov dword ptr [esp + 018h], 4
je short loc_682576
push 0
push 040800000h
push 0120h
push 034h
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
jmp short loc_682578
loc_682576:
xor eax, eax
loc_682578:
mov ecx, esi
push eax
mov dword ptr [esp + 01Ch], ebx
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
