.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleLookAbout@@QAE@H@Z:near
extern CTask_86DA48__constructor:near
extern CTask_86DAC4__constructor:near
extern CTask_86DAC4__constructor2:near
extern CTask_86DAC4__destructor:near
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
extern _ZNK7CWeapon11IsTypeMeleeEv:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_69d460:near
extern _printf:near
extern aComputekillt_0:byte
extern g_InterestingEvents:byte
extern random:near
extern sub_5f79c0:near
extern sub_5f8510:near
extern sub_69c850:near
public sub_69d460
public loc_69d515
public loc_69d530
public loc_69d60b
public loc_69d68a
public loc_69d6ad
public loc_69d6b5
public loc_69d792
public loc_69d7d7
public loc_69d7d9
public loc_69d823
public loc_69d825
public loc_69d896
public loc_69d8b4
public loc_69d8be
.text segment byte public use32 'CODE'
sub_69d460:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
push -1
push offset _eh_handler_69d460
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0B8h
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 8]
mov esi, ecx
push 0
lea eax, [edi + 0Ch]
push eax
mov ecx, edi
mov dword ptr [esp + 030h], esi
call near ptr sub_5f79c0
push 0
lea ecx, [edi + 0ACh]
push ecx
mov ecx, edi
call near ptr sub_5f79c0
mov eax, dword ptr [edi]
mov dword ptr [esp + 010h], eax
add eax, 8
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [esi + 4]
test eax, eax
je near ptr loc_69d8be
push eax
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je near ptr loc_69d6ad
push eax
call near ptr _ZN10CPedGroups10GetGroupIdEP9CPedGroup
mov ecx, dword ptr [esp + 014h]
mov ebx, eax
imul eax, eax, 02D4h
add eax, offset _ZN10CPedGroups9ms_groupsE
add esp, 4
cmp eax, ecx
jne short loc_69d515
push offset aComputekillt_0
call near ptr _printf
add esp, 4
mov ecx, dword ptr [esp + 0C4h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 4
loc_69d515:
lea edx, [esp + 0A0h]
push edx
push eax
push ecx
call near ptr sub_69c850
add esp, 0Ch
mov dword ptr [esp + 010h], 0
nop
loc_69d530:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 01Ch]
push eax
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov esi, eax
test esi, esi
je near ptr loc_69d68a
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_69d68a
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
lea ecx, [ecx + esi*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
je near ptr loc_69d60b
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [edx + 4]
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
lea ecx, [ecx + eax*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
jne short loc_69d60b
push ebx
lea ecx, [esp + 038h]
call near ptr CTask_86DAC4__constructor2
lea ecx, [esp + 020h]
mov dword ptr [esp + 0CCh], 0
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 020h], offset _ZTV15CTaskSimpleNone
push -1
lea edx, [esp + 024h]
push edx
push 0
lea eax, [esp + 040h]
push eax
push 1
push esi
mov ecx, edi
mov byte ptr [esp + 0E4h], 1
call near ptr sub_5f8510
lea ecx, [esp + 020h]
mov byte ptr [esp + 0CCh], 0
mov dword ptr [esp + 020h], offset _ZTV15CTaskSimpleNone
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 034h]
mov dword ptr [esp + 0CCh], 0FFFFFFFFh
call near ptr CTask_86DAC4__destructor
jmp short loc_69d68a
loc_69d60b:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + ecx*4 + 0A0h]
push edx
push ebx
lea ecx, [esp + 054h]
call near ptr CTask_86DA48__constructor
lea ecx, [esp + 014h]
mov dword ptr [esp + 0CCh], 2
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 014h], offset _ZTV15CTaskSimpleNone
push -1
lea eax, [esp + 018h]
push eax
push 0
lea ecx, [esp + 058h]
push ecx
push 1
push esi
mov ecx, edi
mov byte ptr [esp + 0E4h], 3
call near ptr sub_5f8510
lea ecx, [esp + 014h]
mov byte ptr [esp + 0CCh], 2
mov dword ptr [esp + 014h], offset _ZTV15CTaskSimpleNone
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 04Ch]
mov dword ptr [esp + 0CCh], 0FFFFFFFFh
call near ptr _CTask_86DA48__destructor
loc_69d68a:
mov eax, dword ptr [esp + 010h]
inc eax
cmp eax, 8
mov dword ptr [esp + 010h], eax
jl near ptr loc_69d530
mov ecx, dword ptr [esp + 01Ch]
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
push eax
push 018h
jmp near ptr loc_69d8b4
loc_69d6ad:
mov dword ptr [esp + 010h], 0
loc_69d6b5:
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 01Ch]
push edx
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov ebx, eax
test ebx, ebx
je near ptr loc_69d896
mov ecx, ebx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_69d896
movsx eax, byte ptr [ebx + 0718h]
imul eax, eax, 01Ch
lea ecx, [eax + ebx*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
je near ptr loc_69d792
mov eax, dword ptr [esi + 4]
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
lea ecx, [ecx + eax*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
jne short loc_69d792
mov edx, dword ptr [esi + 4]
push edx
lea ecx, [esp + 038h]
call near ptr CTask_86DAC4__constructor
lea ecx, [esp + 014h]
mov dword ptr [esp + 0CCh], 4
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 014h], offset _ZTV15CTaskSimpleNone
push -1
lea eax, [esp + 018h]
push eax
push 0
lea ecx, [esp + 040h]
push ecx
push 1
push ebx
mov ecx, edi
mov byte ptr [esp + 0E4h], 5
call near ptr sub_5f8510
lea ecx, [esp + 014h]
mov byte ptr [esp + 0CCh], 4
mov dword ptr [esp + 014h], offset _ZTV15CTaskSimpleNone
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 034h]
mov dword ptr [esp + 0CCh], 0FFFFFFFFh
call near ptr CTask_86DAC4__destructor
jmp near ptr loc_69d896
loc_69d792:
lea ecx, [esp + 060h]
call near ptr _ZN20CTaskComplexSequenceC2Ev
push 038h
mov dword ptr [esp + 0D0h], 6
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov byte ptr [esp + 0CCh], 7
je short loc_69d7d7
mov edx, dword ptr [esi + 4]
push 1
push 0
push 0
push 0
push -1
push edx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp short loc_69d7d9
loc_69d7d7:
xor eax, eax
loc_69d7d9:
push eax
lea ecx, [esp + 064h]
mov byte ptr [esp + 0D0h], 6
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 034h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 020h], esi
test esi, esi
mov byte ptr [esp + 0CCh], 8
je short loc_69d823
push 07D0h
push 03E8h
call near ptr random
add esp, 8
push eax
mov ecx, esi
call near ptr ??0CTaskSimpleLookAbout@@QAE@H@Z
jmp short loc_69d825
loc_69d823:
xor eax, eax
loc_69d825:
push eax
lea ecx, [esp + 064h]
mov byte ptr [esp + 0D0h], 6
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
lea ecx, [esp + 02Ch]
call near ptr _ZN11CTaskSimpleC2Ev
mov esi, offset _ZTV15CTaskSimpleNone
mov dword ptr [esp + 02Ch], esi
push -1
lea eax, [esp + 030h]
push eax
push 0
lea ecx, [esp + 06Ch]
push ecx
push 1
push ebx
mov ecx, edi
mov byte ptr [esp + 0E4h], 9
call near ptr sub_5f8510
lea ecx, [esp + 02Ch]
mov byte ptr [esp + 0CCh], 6
mov dword ptr [esp + 02Ch], esi
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 060h]
mov dword ptr [esp + 0CCh], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequenceD2Ev
mov esi, dword ptr [esp + 028h]
loc_69d896:
mov eax, dword ptr [esp + 010h]
inc eax
cmp eax, 8
mov dword ptr [esp + 010h], eax
jl near ptr loc_69d6b5
mov ecx, dword ptr [esp + 01Ch]
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
push eax
push 017h
loc_69d8b4:
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
loc_69d8be:
mov ecx, dword ptr [esp + 0C4h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
mov esp, ebp
pop ebp
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
