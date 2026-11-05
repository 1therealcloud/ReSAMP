.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleLookAbout@@QAE@H@Z:near
extern CTask_86DA48__constructor:near
extern _CTask_86DA48__destructor:near
extern _ZN10CPedGroups10GetGroupIdEP9CPedGroup:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN10CPedGroups9ms_groupsE:byte
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN20CTaskComplexSequenceD2Ev:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN5CTasknwEj:near
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern _ZNK19CPedGroupMembership9GetMemberEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_69d170:near
extern _printf:near
extern aComputekillt_0:byte
extern g_InterestingEvents:byte
extern random:near
extern sub_5f79c0:near
extern sub_5f8510:near
extern sub_69c850:near
public sub_69d170
public loc_69d21d
public loc_69d231
public loc_69d2d0
public loc_69d2eb
public loc_69d2f1
public loc_69d35d
public loc_69d35f
public loc_69d3a9
public loc_69d3ab
public loc_69d41c
public loc_69d436
public loc_69d440
.text segment byte public use32 'CODE'
sub_69d170:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
push -1
push offset _eh_handler_69d170
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 098h
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 8]
mov ebx, ecx
push 0
lea eax, [edi + 0Ch]
push eax
mov ecx, edi
mov dword ptr [esp + 030h], ebx
call near ptr sub_5f79c0
push 0
lea ecx, [edi + 0ACh]
push ecx
mov ecx, edi
call near ptr sub_5f79c0
mov esi, dword ptr [edi]
mov eax, dword ptr [ebx + 4]
test eax, eax
lea edx, [esi + 8]
mov dword ptr [esp + 010h], edx
je near ptr loc_69d440
push eax
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je near ptr loc_69d2eb
push eax
call near ptr _ZN10CPedGroups10GetGroupIdEP9CPedGroup
mov ebx, eax
imul eax, eax, 02D4h
add eax, offset _ZN10CPedGroups9ms_groupsE
add esp, 4
cmp eax, esi
jne short loc_69d21d
push offset aComputekillt_0
call near ptr _printf
add esp, 4
mov ecx, dword ptr [esp + 0A4h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 4
loc_69d21d:
lea ecx, [esp + 080h]
push ecx
push eax
push esi
call near ptr sub_69c850
add esp, 0Ch
xor edi, edi
loc_69d231:
mov ecx, dword ptr [esp + 010h]
push edi
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov esi, eax
test esi, esi
je near ptr loc_69d2d0
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_69d2d0
mov edx, dword ptr [esp + edi*4 + 080h]
push edx
push ebx
lea ecx, [esp + 034h]
call near ptr CTask_86DA48__constructor
lea ecx, [esp + 014h]
mov dword ptr [esp + 0ACh], 0
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 014h], offset _ZTV15CTaskSimpleNone
push -1
lea eax, [esp + 018h]
push eax
push 0
lea ecx, [esp + 038h]
push ecx
mov ecx, dword ptr [ebp + 8]
push 1
push esi
mov byte ptr [esp + 0C4h], 1
call near ptr sub_5f8510
lea ecx, [esp + 014h]
mov byte ptr [esp + 0ACh], 0
mov dword ptr [esp + 014h], offset _ZTV15CTaskSimpleNone
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 0ACh], 0FFFFFFFFh
call near ptr _CTask_86DA48__destructor
loc_69d2d0:
inc edi
cmp edi, 8
jl near ptr loc_69d231
mov ecx, dword ptr [esp + 010h]
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
push eax
push 018h
jmp near ptr loc_69d436
loc_69d2eb:
xor esi, esi
mov dword ptr [esp + 01Ch], esi
loc_69d2f1:
mov ecx, dword ptr [esp + 010h]
push esi
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov ebx, eax
test ebx, ebx
je near ptr loc_69d41c
mov ecx, ebx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_69d41c
lea ecx, [esp + 040h]
call near ptr _ZN20CTaskComplexSequenceC2Ev
push 038h
mov dword ptr [esp + 0B0h], 2
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov byte ptr [esp + 0ACh], 3
je short loc_69d35d
mov edx, dword ptr [esp + 028h]
mov ecx, dword ptr [edx + 4]
push 1
push 0
push 0
push 0
push -1
push ecx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp short loc_69d35f
loc_69d35d:
xor eax, eax
loc_69d35f:
push eax
lea ecx, [esp + 044h]
mov byte ptr [esp + 0B0h], 2
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 034h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 014h], esi
test esi, esi
mov byte ptr [esp + 0ACh], 4
je short loc_69d3a9
push 07D0h
push 03E8h
call near ptr random
add esp, 8
push eax
mov ecx, esi
call near ptr ??0CTaskSimpleLookAbout@@QAE@H@Z
jmp short loc_69d3ab
loc_69d3a9:
xor eax, eax
loc_69d3ab:
push eax
lea ecx, [esp + 044h]
mov byte ptr [esp + 0B0h], 2
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
lea ecx, [esp + 020h]
call near ptr _ZN11CTaskSimpleC2Ev
mov esi, offset _ZTV15CTaskSimpleNone
mov dword ptr [esp + 020h], esi
push -1
lea edx, [esp + 024h]
push edx
push 0
lea eax, [esp + 04Ch]
push eax
push 1
push ebx
mov ecx, edi
mov byte ptr [esp + 0C4h], 5
call near ptr sub_5f8510
lea ecx, [esp + 020h]
mov byte ptr [esp + 0ACh], 2
mov dword ptr [esp + 020h], esi
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 040h]
mov dword ptr [esp + 0ACh], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequenceD2Ev
mov esi, dword ptr [esp + 01Ch]
loc_69d41c:
inc esi
cmp esi, 8
mov dword ptr [esp + 01Ch], esi
jl near ptr loc_69d2f1
mov ecx, dword ptr [esp + 010h]
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
push eax
push 017h
loc_69d436:
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
loc_69d440:
mov ecx, dword ptr [esp + 0A4h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
mov esp, ebp
pop ebp
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
