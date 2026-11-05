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
extern _eh_handler_683120:near
extern unk_86fc7c:byte
public _ZN24CTaskComplexPartnerShove18GetPartnerSequenceEv
public loc_683160
public loc_683162
public loc_68319c
public loc_68319e
public loc_6831e2
public loc_683211
public loc_683213
.text segment byte public use32 'CODE'
_ZN24CTaskComplexPartnerShove18GetPartnerSequenceEv:
push -1
push offset _eh_handler_683120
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
je short loc_683160
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov esi, eax
jmp short loc_683162
loc_683160:
xor esi, esi
loc_683162:
or ebx, 0FFFFFFFFh
push 028h
mov dword ptr [esp + 01Ch], ebx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 0Ch], eax
test eax, eax
mov dword ptr [esp + 018h], 1
je short loc_68319c
mov ecx, dword ptr ds:[unk_86fc7c]
mov edx, dword ptr [edi + 038h]
push 03A83126Fh
push ecx
push edx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
jmp short loc_68319e
loc_68319c:
xor eax, eax
loc_68319e:
push eax
mov ecx, esi
mov dword ptr [esp + 01Ch], ebx
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov al, byte ptr [edi + 058h]
test al, al
push 020h
je short loc_6831e2
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 0Ch], eax
test eax, eax
mov dword ptr [esp + 018h], 2
je short loc_683211
push 0
push 040800000h
push 0A4h
push 0
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
jmp short loc_683213
loc_6831e2:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 0Ch], eax
test eax, eax
mov dword ptr [esp + 018h], 3
je short loc_683211
push 0
push 040800000h
push 08Eh
push 0
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
jmp short loc_683213
loc_683211:
xor eax, eax
loc_683213:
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
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
