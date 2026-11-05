.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN29CTaskSimplePlayHandSignalAnimC2E11AnimationIdfhb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_61b2f0:near
extern random:near
public sub_61b2f0
public loc_61b349
public loc_61b34b
public loc_61b391
public loc_61b393
public loc_61b3dc
public loc_61b3de
public loc_61b404
public loc_61b444
.text segment byte public use32 'CODE'
sub_61b2f0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_61b2f0
push eax
mov eax, dword ptr [esp + 010h]
cmp eax, 0CBh
mov dword ptr fs:[0], esp
push ebx
push esi
push edi
mov ebx, ecx
je near ptr loc_61b404
cmp eax, 01A9h
jne near ptr loc_61b444
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 1
je short loc_61b349
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov edi, eax
jmp short loc_61b34b
loc_61b349:
xor edi, edi
loc_61b34b:
push 020h
mov dword ptr [esp + 018h], 0FFFFFFFFh
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 01Ch], esi
test esi, esi
mov dword ptr [esp + 014h], 2
je short loc_61b391
push 041000000h
push 0
push 0
push 05DCh
push 0
call near ptr random
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_61b393
loc_61b391:
xor eax, eax
loc_61b393:
push eax
mov ecx, edi
mov dword ptr [esp + 018h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 3
je short loc_61b3dc
mov edx, dword ptr [ebx + 010h]
xor ecx, ecx
mov cl, byte ptr [ebx + 014h]
shl cl, 4
sar cl, 7
push 0
push ecx
mov ecx, dword ptr [ebx + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN29CTaskSimplePlayHandSignalAnimC2E11AnimationIdfhb
jmp short loc_61b3de
loc_61b3dc:
xor eax, eax
loc_61b3de:
push eax
mov ecx, edi
mov dword ptr [esp + 018h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov eax, edi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_61b404:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_61b444
push 041000000h
push 0
push 1
push 0
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_61b444:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
xor eax, eax
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
