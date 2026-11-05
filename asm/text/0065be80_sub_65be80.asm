.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexLeaveAnyCar@@6B@:byte
extern CTaskSimpleTired__ctor:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN18CTaskComplexWanderC2Eihbf:near
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86F690:byte
extern _eh_handler_65be80:near
extern dummy_65BE00:near
extern unk_86fcb0:byte
public sub_65be80
public loc_65bef5
public loc_65bef7
public loc_65bf2f
public loc_65bf31
public loc_65bf84
public loc_65bfa7
public loc_65bff6
public loc_65c043
public loc_65c053
public loc_65c055
public loc_65c068
.text segment byte public use32 'CODE'
sub_65be80:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_65be80
push eax
mov dword ptr fs:[0], esp
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [esp + 018h]
xor eax, eax
cmp ecx, 02CAh
jg near ptr loc_65c043
je near ptr loc_65bff6
sub ecx, 0CBh
je near ptr loc_65bfa7
sub ecx, 029h
jne near ptr loc_65c055
cmp dword ptr [edi + 030h], 6
jne near ptr loc_65c053
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 3
je short loc_65bef5
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov esi, eax
jmp short loc_65bef7
loc_65bef5:
xor esi, esi
loc_65bef7:
or edi, 0FFFFFFFFh
push 020h
mov dword ptr [esp + 014h], edi
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 4
je short loc_65bf2f
push 0
push 040800000h
push 0A5h
push 0
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
jmp short loc_65bf31
loc_65bf2f:
xor eax, eax
loc_65bf31:
push eax
mov ecx, esi
mov dword ptr [esp + 014h], edi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 5
je short loc_65bf84
push 07D0h
mov ecx, eax
call near ptr CTaskSimpleTired__ctor
push eax
mov ecx, esi
mov dword ptr [esp + 014h], edi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov eax, esi
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_65bf84:
xor eax, eax
push eax
mov ecx, esi
mov dword ptr [esp + 014h], edi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov eax, esi
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_65bfa7:
mov eax, dword ptr [esp + 01Ch]
push eax
mov ecx, edi
call near ptr dummy_65BE00
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 2
je near ptr loc_65c053
push 041000000h
push 0
push 0
push 0
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_65bff6:
push 014h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 0
je short loc_65c053
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset ??_7CTaskComplexLeaveAnyCar@@6B@
mov dword ptr [esi + 0Ch], 0
mov byte ptr [esi + 010h], 0
mov byte ptr [esi + 011h], 1
mov eax, esi
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_65c043:
cmp ecx, 0390h
je short loc_65c068
cmp ecx, 0516h
jne short loc_65c055
loc_65c053:
xor eax, eax
loc_65c055:
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_65c068:
push 028h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 1
je short loc_65c053
mov ecx, dword ptr ds:[unk_86fcb0]
mov eax, dword ptr [edi + 030h]
xor edx, edx
mov dl, byte ptr [edi + 040h]
push ecx
push 0
mov ecx, esi
push edx
push eax
call near ptr _ZN18CTaskComplexWanderC2Eihbf
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset __vt__CTask_86F690
pop edi
mov eax, esi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
