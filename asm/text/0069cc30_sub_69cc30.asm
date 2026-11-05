.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleLookAbout@@QAE@H@Z:near
extern CTask_86DA48__constructor:near
extern _CTask_86DA48__destructor:near
extern _ZN10CPedGroups9ms_groupsE:byte
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN20CTaskComplexSequenceD2Ev:near
extern _ZN22CTaskSimpleGangDriveByC2EP7CEntityPK7CVectorfaab:near
extern _ZN22CTaskSimpleGangDriveByD2Ev:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN5CTasknwEj:near
extern _ZNK12CTaskManager14FindTaskByTypeEii:near
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern _ZNK19CPedGroupMembership9GetMemberEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_69cc30:near
extern _printf:near
extern aComputekillthr:byte
extern g_InterestingEvents:byte
extern random:near
extern sub_5f79c0:near
extern sub_5f8510:near
extern sub_69c850:near
public sub_69cc30
public loc_69cce5
public loc_69ccf6
public loc_69cd39
public loc_69cdca
public loc_69ce42
public loc_69ce5d
public loc_69ce65
public loc_69ceac
public loc_69cf3f
public loc_69cf87
public loc_69cf89
public loc_69cfd6
public loc_69cfd8
public loc_69d052
public loc_69d070
public loc_69d07a
.text segment byte public use32 'CODE'
sub_69cc30:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
push -1
push offset _eh_handler_69cc30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0E8h
push ebx
mov ebx, dword ptr [ebp + 8]
push esi
push edi
mov edi, ecx
push 0
lea eax, [ebx + 0Ch]
push eax
mov ecx, ebx
mov dword ptr [esp + 01Ch], edi
call near ptr sub_5f79c0
push 0
lea ecx, [ebx + 0ACh]
push ecx
mov ecx, ebx
call near ptr sub_5f79c0
mov esi, dword ptr [ebx]
mov eax, dword ptr [edi + 4]
test eax, eax
lea edx, [esi + 8]
mov dword ptr [esp + 010h], edx
je near ptr loc_69d07a
mov eax, dword ptr [eax + 047Ch]
push 0F3h
push 3
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager14FindTaskByTypeEii
test eax, eax
je near ptr loc_69ce5d
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [esp + 0Ch], eax
imul eax, eax, 02D4h
add eax, offset _ZN10CPedGroups9ms_groupsE
cmp eax, esi
jne short loc_69cce5
push offset aComputekillthr
call near ptr _printf
add esp, 4
mov ecx, dword ptr [esp + 0F4h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 4
loc_69cce5:
lea ecx, [esp + 048h]
push ecx
push eax
push esi
call near ptr sub_69c850
add esp, 0Ch
xor edi, edi
loc_69ccf6:
mov ecx, dword ptr [esp + 010h]
push edi
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov esi, eax
test esi, esi
je near ptr loc_69ce42
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_69ce42
mov eax, dword ptr [esi + 046Ch]
shr eax, 8
and eax, 1
je short loc_69cd39
mov edx, dword ptr [esi + 058Ch]
cmp dword ptr [edx + 0460h], esi
je near ptr loc_69ce42
loc_69cd39:
test eax, eax
mov eax, dword ptr [esp + edi*4 + 048h]
je near ptr loc_69cdca
push 0
push 8
push 05Ah
push 042700000h
push 0
push eax
lea ecx, [esp + 080h]
call near ptr _ZN22CTaskSimpleGangDriveByC2EP7CEntityPK7CVectorfaab
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 0FCh], 0
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 01Ch], offset _ZTV15CTaskSimpleNone
push -1
lea ecx, [esp + 020h]
push ecx
push 0
lea edx, [esp + 074h]
push edx
push 1
push esi
mov ecx, ebx
mov byte ptr [esp + 0114h], 1
call near ptr sub_5f8510
lea ecx, [esp + 01Ch]
mov byte ptr [esp + 0FCh], 0
mov dword ptr [esp + 01Ch], offset _ZTV15CTaskSimpleNone
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 068h]
mov dword ptr [esp + 0FCh], 0FFFFFFFFh
call near ptr _ZN22CTaskSimpleGangDriveByD2Ev
jmp short loc_69ce42
loc_69cdca:
mov ecx, dword ptr [esp + 0Ch]
push eax
push ecx
lea ecx, [esp + 03Ch]
call near ptr CTask_86DA48__constructor
lea ecx, [esp + 014h]
mov dword ptr [esp + 0FCh], 2
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 014h], offset _ZTV15CTaskSimpleNone
push -1
lea edx, [esp + 018h]
push edx
push 0
lea eax, [esp + 040h]
push eax
push 1
push esi
mov ecx, ebx
mov byte ptr [esp + 0114h], 3
call near ptr sub_5f8510
lea ecx, [esp + 014h]
mov byte ptr [esp + 0FCh], 2
mov dword ptr [esp + 014h], offset _ZTV15CTaskSimpleNone
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 034h]
mov dword ptr [esp + 0FCh], 0FFFFFFFFh
call near ptr _CTask_86DA48__destructor
loc_69ce42:
inc edi
cmp edi, 8
jl near ptr loc_69ccf6
mov ecx, dword ptr [esp + 010h]
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
push eax
push 018h
jmp near ptr loc_69d070
loc_69ce5d:
mov dword ptr [esp + 0Ch], 0
loc_69ce65:
mov ecx, dword ptr [esp + 0Ch]
push ecx
mov ecx, dword ptr [esp + 014h]
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov esi, eax
test esi, esi
je near ptr loc_69d052
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_69d052
mov eax, dword ptr [esi + 046Ch]
shr eax, 8
and eax, 1
je short loc_69ceac
mov edx, dword ptr [esi + 058Ch]
cmp dword ptr [edx + 0460h], esi
je near ptr loc_69d052
loc_69ceac:
test eax, eax
je near ptr loc_69cf3f
mov eax, dword ptr [edi + 4]
push 0
push 8
push 05Ah
push 042700000h
push 0
push eax
lea ecx, [esp + 080h]
call near ptr _ZN22CTaskSimpleGangDriveByC2EP7CEntityPK7CVectorfaab
lea ecx, [esp + 024h]
mov dword ptr [esp + 0FCh], 4
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 024h], offset _ZTV15CTaskSimpleNone
push -1
lea ecx, [esp + 028h]
push ecx
push 0
lea edx, [esp + 074h]
push edx
push 1
push esi
mov ecx, ebx
mov byte ptr [esp + 0114h], 5
call near ptr sub_5f8510
lea ecx, [esp + 024h]
mov byte ptr [esp + 0FCh], 4
mov dword ptr [esp + 024h], offset _ZTV15CTaskSimpleNone
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 068h]
mov dword ptr [esp + 0FCh], 0FFFFFFFFh
call near ptr _ZN22CTaskSimpleGangDriveByD2Ev
jmp near ptr loc_69d052
loc_69cf3f:
lea ecx, [esp + 0B0h]
call near ptr _ZN20CTaskComplexSequenceC2Ev
push 038h
mov dword ptr [esp + 0100h], 6
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov byte ptr [esp + 0FCh], 7
je short loc_69cf87
mov ecx, dword ptr [edi + 4]
push 1
push 0
push 0
push 0
push -1
push ecx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp short loc_69cf89
loc_69cf87:
xor eax, eax
loc_69cf89:
push eax
lea ecx, [esp + 0B4h]
mov byte ptr [esp + 0100h], 6
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 034h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 01Ch], edi
test edi, edi
mov byte ptr [esp + 0FCh], 8
je short loc_69cfd6
push 07D0h
push 03E8h
call near ptr random
add esp, 8
push eax
mov ecx, edi
call near ptr ??0CTaskSimpleLookAbout@@QAE@H@Z
jmp short loc_69cfd8
loc_69cfd6:
xor eax, eax
loc_69cfd8:
push eax
lea ecx, [esp + 0B4h]
mov byte ptr [esp + 0100h], 6
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
lea ecx, [esp + 02Ch]
call near ptr _ZN11CTaskSimpleC2Ev
mov edi, offset _ZTV15CTaskSimpleNone
mov dword ptr [esp + 02Ch], edi
push -1
lea edx, [esp + 030h]
push edx
push 0
lea eax, [esp + 0BCh]
push eax
push 1
push esi
mov ecx, ebx
mov byte ptr [esp + 0114h], 9
call near ptr sub_5f8510
lea ecx, [esp + 02Ch]
mov byte ptr [esp + 0FCh], 6
mov dword ptr [esp + 02Ch], edi
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 0B0h]
mov dword ptr [esp + 0FCh], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequenceD2Ev
mov edi, dword ptr [esp + 014h]
loc_69d052:
mov eax, dword ptr [esp + 0Ch]
inc eax
cmp eax, 8
mov dword ptr [esp + 0Ch], eax
jl near ptr loc_69ce65
mov ecx, dword ptr [esp + 010h]
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
push eax
push 017h
loc_69d070:
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
loc_69d07a:
mov ecx, dword ptr [esp + 0F4h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
mov esp, ebp
pop ebp
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
