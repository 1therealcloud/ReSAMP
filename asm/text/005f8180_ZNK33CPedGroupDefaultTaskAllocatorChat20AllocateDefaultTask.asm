.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern CTaskSimpleMoveAchieveHeading__ctor:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN20CTaskComplexSequenceD2Ev:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN23CTaskSimpleRunTimedAnimC2E12AssocGroupId11AnimationIdffiiPKcb:near
extern _ZN5CTasknwEj:near
extern _ZNK20CTaskComplexSequence5CloneEv:near
extern _ZTV15CTaskSimpleChat:byte
extern __ftol2:near
extern __vector_constructor:near
extern __vector_destructor:near
extern _eh_handler_5f8180:near
extern _rand:near
extern aChat:byte
extern unk_858b14:byte
extern unk_859a90:byte
extern unk_86fc7c:byte
extern unk_86fc80:byte
extern unk_86fc84:byte
extern unk_86fc88:byte
public _ZNK33CPedGroupDefaultTaskAllocatorChat20AllocateDefaultTasksEP9CPedGroupP4CPed
public loc_5f81c5
public loc_5f81d7
public loc_5f81e9
public loc_5f81fb
public loc_5f820d
public loc_5f821f
public loc_5f8231
public loc_5f8243
public loc_5f8270
public loc_5f829e
public loc_5f82a1
public loc_5f82bf
public loc_5f82c1
public loc_5f8318
public loc_5f831a
public loc_5f8348
public loc_5f8360
public loc_5f83b5
public loc_5f8406
public loc_5f840b
public loc_5f8438
public loc_5f843a
public loc_5f843b
public loc_5f8471
public loc_5f8480
public loc_5f849b
public loc_5f84b3
public loc_5f84b8
.text segment byte public use32 'CODE'
_ZNK33CPedGroupDefaultTaskAllocatorChat20AllocateDefaultTasksEP9CPedGroupP4CPed:
push -1
push offset _eh_handler_5f8180
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0234h
push ebx
mov ebx, dword ptr [esp + 0248h]
mov eax, dword ptr [ebx + 0Ch]
push ebp
push esi
push edi
xor ebp, ebp
xor edi, edi
cmp eax, ebp
mov dword ptr [esp + 010h], edi
je short loc_5f81c5
mov dword ptr [esp + 010h], 1
mov edi, dword ptr [esp + 010h]
mov dword ptr [esp + 024h], ebp
loc_5f81c5:
cmp dword ptr [ebx + 010h], ebp
je short loc_5f81d7
mov dword ptr [esp + edi*4 + 024h], 1
inc edi
mov dword ptr [esp + 010h], edi
loc_5f81d7:
cmp dword ptr [ebx + 014h], ebp
je short loc_5f81e9
mov dword ptr [esp + edi*4 + 024h], 2
inc edi
mov dword ptr [esp + 010h], edi
loc_5f81e9:
cmp dword ptr [ebx + 018h], ebp
je short loc_5f81fb
mov dword ptr [esp + edi*4 + 024h], 3
inc edi
mov dword ptr [esp + 010h], edi
loc_5f81fb:
cmp dword ptr [ebx + 01Ch], ebp
je short loc_5f820d
mov dword ptr [esp + edi*4 + 024h], 4
inc edi
mov dword ptr [esp + 010h], edi
loc_5f820d:
cmp dword ptr [ebx + 020h], ebp
je short loc_5f821f
mov dword ptr [esp + edi*4 + 024h], 5
inc edi
mov dword ptr [esp + 010h], edi
loc_5f821f:
cmp dword ptr [ebx + 024h], ebp
je short loc_5f8231
mov dword ptr [esp + edi*4 + 024h], 6
inc edi
mov dword ptr [esp + 010h], edi
loc_5f8231:
cmp dword ptr [ebx + 028h], ebp
je short loc_5f8243
mov dword ptr [esp + edi*4 + 024h], 7
inc edi
mov dword ptr [esp + 010h], edi
loc_5f8243:
push offset _ZN20CTaskComplexSequenceD2Ev
push offset _ZN20CTaskComplexSequenceC2Ev
push 8
push 040h
lea eax, [esp + 054h]
push eax
call near ptr __vector_constructor
cmp edi, ebp
mov dword ptr [esp + 024Ch], ebp
jle near ptr loc_5f8348
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5f8270:
mov esi, dword ptr [esp + ebp*4 + 024h]
mov ebx, dword ptr [ebx + esi*4 + 0Ch]
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov byte ptr [esp + 024Ch], 1
je short loc_5f82bf
mov ecx, dword ptr [ebx + 014h]
test ecx, ecx
je short loc_5f829e
add ecx, 030h
jmp short loc_5f82a1
loc_5f829e:
lea ecx, [ebx + 4]
loc_5f82a1:
mov edx, dword ptr ds:[unk_86fc88]
push 0
push 0
push edx
mov edx, dword ptr ds:[unk_86fc84]
push edx
push ecx
push 4
mov ecx, eax
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
jmp short loc_5f82c1
loc_5f82bf:
xor eax, eax
loc_5f82c1:
shl esi, 6
lea edi, [esp + esi*1 + 044h]
push eax
mov ecx, edi
mov byte ptr [esp + 0250h], 0
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov byte ptr [esp + 024Ch], 2
je short loc_5f8318
mov ecx, dword ptr [ebx + 0558h]
mov edx, dword ptr ds:[unk_86fc80]
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr ds:[unk_86fc7c]
push edx
mov edx, dword ptr [esp + 01Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleMoveAchieveHeading__ctor
jmp short loc_5f831a
loc_5f8318:
xor eax, eax
loc_5f831a:
push eax
mov ecx, edi
mov byte ptr [esp + 0250h], 0
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov eax, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 0254h]
inc ebp
cmp ebp, eax
mov dword ptr [esp + esi*1 + 074h], 1
jl near ptr loc_5f8270
mov edi, eax
loc_5f8348:
test edi, edi
jle near ptr loc_5f8471
fild dword ptr [esp + 010h]
mov dword ptr [esp + 018h], edi
fstp dword ptr [esp + 020h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5f8360:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fld dword ptr [esp + 020h]
fmul st(0), st(1)
call near ptr __ftol2
fstp st(0)
mov dword ptr [esp + 01Ch], eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859a90]
call near ptr __ftol2
mov edi, 0BB8h
sub edi, eax
xor ebx, ebx
loc_5f83b5:
cmp dword ptr [esp + 01Ch], ebx
mov ebp, dword ptr [esp + ebx*4 + 024h]
jne short loc_5f840b
push 034h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 014h], esi
test esi, esi
mov byte ptr [esp + 024Ch], 3
je short loc_5f8406
push 0
push offset aChat
push 01A0h
push edi
push 0C0800000h
push 040800000h
push 0Ch
push 0
mov ecx, esi
call near ptr _ZN23CTaskSimpleRunTimedAnimC2E12AssocGroupId11AnimationIdffiiPKcb
mov dword ptr [esi], offset _ZTV15CTaskSimpleChat
push esi
jmp short loc_5f843b
loc_5f8406:
xor esi, esi
push esi
jmp short loc_5f843b
loc_5f840b:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov byte ptr [esp + 024Ch], 4
je short loc_5f8438
push 041000000h
push 0
push 0
push edi
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_5f843a
loc_5f8438:
xor eax, eax
loc_5f843a:
push eax
loc_5f843b:
shl ebp, 6
lea ecx, [esp + ebp*1 + 048h]
mov byte ptr [esp + 0250h], 0
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov eax, dword ptr [esp + 010h]
inc ebx
cmp ebx, eax
jl near ptr loc_5f83b5
dec dword ptr [esp + 018h]
jne near ptr loc_5f8360
mov edi, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 0254h]
loc_5f8471:
xor ebp, ebp
test edi, edi
jle short loc_5f84b8
jmp short loc_5f8480
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5f8480:
mov eax, dword ptr [esp + 0258h]
test eax, eax
mov esi, dword ptr [esp + ebp*4 + 024h]
je short loc_5f849b
lea ecx, [esi + esi*4]
cmp dword ptr [ebx + ecx*4 + 021Ch], eax
jne short loc_5f84b3
loc_5f849b:
mov edx, esi
shl edx, 6
lea ecx, [esp + edx*1 + 044h]
call near ptr _ZNK20CTaskComplexSequence5CloneEv
lea ecx, [esi + esi*4]
mov dword ptr [ebx + ecx*4 + 0220h], eax
loc_5f84b3:
inc ebp
cmp ebp, edi
jl short loc_5f8480
loc_5f84b8:
push offset _ZN20CTaskComplexSequenceD2Ev
push 8
push 040h
lea edx, [esp + 050h]
push edx
mov dword ptr [esp + 025Ch], 0FFFFFFFFh
call near ptr __vector_destructor
mov ecx, dword ptr [esp + 0244h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0240h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
