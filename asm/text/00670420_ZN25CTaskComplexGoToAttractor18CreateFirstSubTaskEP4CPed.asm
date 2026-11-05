.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern CTaskSimpleSlideToCoord__ctor:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_670420:near
extern sub_616920:near
extern unk_86fc84:byte
extern unk_86fc88:byte
public _ZN25CTaskComplexGoToAttractor18CreateFirstSubTaskEP4CPed
public loc_67044f
public loc_67048b
public loc_670494
public loc_6704d7
public loc_6704de
public loc_670503
public loc_670505
public loc_670546
public loc_670548
public loc_670587
public loc_670589
public loc_670597
.text segment byte public use32 'CODE'
_ZN25CTaskComplexGoToAttractor18CreateFirstSubTaskEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_670420
push eax
mov dword ptr fs:[0], esp
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 0Ch]
mov eax, dword ptr [ecx]
mov ebp, dword ptr [edi + 028h]
call dword ptr [eax]
cmp eax, 4
jne short loc_67044f
mov ebp, 6
loc_67044f:
mov ebx, dword ptr [esp + 020h]
test dword ptr [ebx + 0474h], 0200000h
je short loc_6704de
lea esi, [edi + 010h]
push esi
call near ptr sub_616920
fld dword ptr [esi + 8]
mov eax, dword ptr [ebx + 014h]
fld dword ptr [esi + 4]
fld dword ptr [esi]
add esp, 4
test eax, eax
je short loc_67048b
fstp dword ptr [eax + 030h]
mov ecx, dword ptr [ebx + 014h]
fstp dword ptr [ecx + 034h]
mov edx, dword ptr [ebx + 014h]
fstp dword ptr [edx + 038h]
jmp short loc_670494
loc_67048b:
fstp dword ptr [ebx + 4]
fstp dword ptr [ebx + 8]
fstp dword ptr [ebx + 0Ch]
loc_670494:
mov eax, dword ptr [edi + 01Ch]
mov dword ptr [ebx + 055Ch], eax
mov ecx, dword ptr [edi + 01Ch]
push 020h
mov dword ptr [ebx + 0558h], ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je short loc_6704d7
push 041000000h
push 0
push 0
push 0
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp near ptr loc_670597
loc_6704d7:
xor eax, eax
jmp near ptr loc_670597
loc_6704de:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 1
je short loc_670503
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov esi, eax
jmp short loc_670505
loc_670503:
xor esi, esi
loc_670505:
or ebx, 0FFFFFFFFh
push 028h
mov dword ptr [esp + 01Ch], ebx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 2
je short loc_670546
mov edx, dword ptr ds:[unk_86fc88]
mov ecx, dword ptr ds:[unk_86fc84]
push 0
push 0
push edx
push ecx
lea edx, [edi + 010h]
push edx
push ebp
mov ecx, eax
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
jmp short loc_670548
loc_670546:
xor eax, eax
loc_670548:
push eax
mov ecx, esi
mov dword ptr [esp + 01Ch], ebx
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 080h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 3
je short loc_670587
mov ecx, dword ptr [edi + 01Ch]
push 03F000000h
push ecx
add edi, 010h
push edi
mov ecx, eax
call near ptr CTaskSimpleSlideToCoord__ctor
jmp short loc_670589
loc_670587:
xor eax, eax
loc_670589:
push eax
mov ecx, esi
mov dword ptr [esp + 01Ch], ebx
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov eax, esi
loc_670597:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h
.text ends
end
