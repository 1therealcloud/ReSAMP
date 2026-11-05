.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCheat__RecruitCheatsEnabled:near
extern CTask_86E22C__constructor:near
extern _CEvent_86D0A0__constructor:near
extern _CEvent_86D0E0__constructor:near
extern _CEvent_86D0E0__destructor:near
extern _CPool_CPed__handleOf:near
extern _Z13FindPlayerPedi:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN10CPedGroups9ms_groupsE:byte
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN16CEventGroupEventC2EP4CPedP6CEvent:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN19CEventScriptCommandC2EiP5CTaskb:near
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN19CPedGroupMembership28ms_fPlayerGroupMaxSeparationE:byte
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern _ZN23CAEPedSpeechAudioEntity9SetCJMoodEsjsss:near
extern _ZN4CPed25GiveWeaponWhenJoiningGangEv:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CTasknwEj:near
extern _ZN6CEventnwEj:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CRadar13SetEntityBlipE9eBlipTypeij12eBlipDisplayPc:near
extern _ZN6CRadar15ChangeBlipScaleEii:near
extern _ZN6CRadar15SetBlipFriendlyEih:near
extern _ZN6CRadar16ChangeBlipColourEij:near
extern _ZN6CStats12GetStatValueEt:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats27FindMaxNumberOfGroupMembersEv:near
extern _ZN6CStats30DisplayScriptStatUpdateMessageEhjf:near
extern _ZN9CPedGroup7ProcessEv:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv:near
extern _ZNK19CPedGroupMembership8IsMemberEPK4CPed:near
extern _eh_handler_60c840:near
extern aCodeplr:byte
extern fOne:byte
extern sub_5f8020:near
extern sub_5fb210:near
extern unk_858ca0:byte
extern unk_8d1345:byte
extern unk_8d1351:byte
extern unk_8d135d:byte
extern unk_96917c:byte
extern unk_96917d:byte
extern unk_96917e:byte
extern unk_c09928:byte
extern unk_c09950:byte
public _ZN10CPlayerPed23MakeThisPedJoinOurGroupEP4CPed
public loc_60c892
public loc_60c8d5
public loc_60c93e
public loc_60c972
public loc_60c974
public loc_60c99c
public loc_60c9e0
public loc_60c9f6
public loc_60ca2c
public loc_60cab8
public loc_60caba
public loc_60cbe3
public loc_60cc30
public loc_60cc32
.text segment byte public use32 'CODE'
_ZN10CPlayerPed23MakeThisPedJoinOurGroupEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_60c840
push eax
mov dword ptr fs:[0], esp
sub esp, 03Ch
push ebp
push edi
mov edi, dword ptr [esp + 054h]
mov eax, dword ptr [edi + 0478h]
test ah, 4
mov ebp, ecx
je short loc_60c892
push 0
push 0
push 0
push 03F800000h
push 0
push 052h
call near ptr _ZN4CPed3SayEtjfhhh
pop edi
pop ebp
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr fs:[0], ecx
add esp, 048h
ret 4
loc_60c892:
mov eax, dword ptr [edi + 047Ch]
push 03E8h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne near ptr loc_60cc32
cmp dword ptr [edi + 0598h], 8
je short loc_60c8d5
mov al, byte ptr ds:[unk_96917c]
test al, al
jne short loc_60c8d5
mov al, byte ptr ds:[unk_96917d]
test al, al
jne short loc_60c8d5
mov al, byte ptr ds:[unk_96917e]
test al, al
je near ptr loc_60cc32
loc_60c8d5:
mov eax, dword ptr [ebp + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
push edi
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership8IsMemberEPK4CPed
test al, al
jne near ptr loc_60cc32
push ebx
push esi
or ebx, 0FFFFFFFFh
push ebx
push ebx
push 1
push 02710h
push ebx
call near ptr _ZN23CAEPedSpeechAudioEntity9SetCJMoodEsjsss
add esp, 014h
push 0
push 0
push 1
push 03F800000h
push 0
push 07Fh
mov ecx, ebp
call near ptr _ZN4CPed3SayEtjfhhh
call near ptr _ZN6CStats27FindMaxNumberOfGroupMembersEv
mov esi, eax
mov eax, dword ptr [ebp + 0480h]
movzx ecx, byte ptr [eax + 043h]
cmp esi, ecx
jl short loc_60c93e
movzx esi, byte ptr [eax + 043h]
loc_60c93e:
push 0B5h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fOne]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_60c972
push 0B5h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[unk_858ca0]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_60c974
loc_60c972:
xor esi, esi
loc_60c974:
call near ptr CCheat__RecruitCheatsEnabled
test al, al
je short loc_60c99c
mov eax, dword ptr [ebp + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv
cmp eax, 7
jl short loc_60c9e0
loc_60c99c:
mov eax, dword ptr [ebp + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv
cmp eax, esi
jge near ptr loc_60cbe3
mov eax, dword ptr [ebp + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv
cmp eax, esi
jge near ptr loc_60cbe3
loc_60c9e0:
push edi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je short loc_60c9f6
push edi
lea ecx, [eax + 8]
call near ptr sub_5fb210
loc_60c9f6:
push 028h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 05Ch], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 054h], eax
je short loc_60ca2c
push ebx
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov edx, dword ptr [eax + 038h]
add esp, 4
push 0
push edx
mov ecx, esi
call near ptr CTask_86E22C__constructor
loc_60ca2c:
push 0
push eax
push 3
lea ecx, [esp + 040h]
mov dword ptr [esp + 060h], ebx
call near ptr _ZN19CEventScriptCommandC2EiP5CTaskb
mov eax, dword ptr [edi + 047Ch]
push 0
lea ecx, [esp + 038h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 05Ch], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
mov eax, dword ptr [ebp + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
push edi
add ecx, offset unk_c09928
call near ptr sub_5f8020
mov eax, dword ptr [ebp + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add ecx, offset _ZN10CPedGroups9ms_groupsE
call near ptr _ZN9CPedGroup7ProcessEv
mov ecx, edi
call near ptr _ZN4CPed25GiveWeaponWhenJoiningGangEv
push 010h
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 05Ch], eax
test eax, eax
mov byte ptr [esp + 054h], 2
je short loc_60cab8
push edi
mov ecx, eax
call near ptr _CEvent_86D0A0__constructor
jmp short loc_60caba
loc_60cab8:
xor eax, eax
loc_60caba:
push eax
push ebp
lea ecx, [esp + 028h]
mov byte ptr [esp + 05Ch], 1
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
mov eax, dword ptr [ebp + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
lea edx, [esp + 020h]
push edx
add ecx, offset unk_c09950
mov byte ptr [esp + 058h], 3
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
mov eax, dword ptr [edi + 0470h]
and eax, 0FFEFFFFFh
push 03F800000h
push 0EEh
mov dword ptr [edi + 0470h], eax
call near ptr _ZN6CStats13IncrementStatEtf
push 03F800000h
push 0150h
push 1
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
movzx esi, byte ptr ds:[unk_8d1345]
movzx eax, byte ptr ds:[unk_8d1351]
movzx ecx, byte ptr ds:[unk_8d135d]
shl esi, 8
or esi, eax
add esp, 014h
shl esi, 8
or esi, ecx
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push offset aCodeplr
shl esi, 8
push 2
or esi, 0FFh
push esi
push edi
call near ptr _CPool_CPed__handleOf
push eax
push 2
call near ptr _ZN6CRadar13SetEntityBlipE9eBlipTypeij12eBlipDisplayPc
mov ebx, eax
push 2
push ebx
call near ptr _ZN6CRadar15ChangeBlipScaleEii
push esi
push ebx
call near ptr _ZN6CRadar16ChangeBlipColourEij
push 1
push ebx
call near ptr _ZN6CRadar15SetBlipFriendlyEih
or dword ptr [edi + 0474h], 02000h
mov ebp, dword ptr [ebp + 0480h]
mov eax, dword ptr [ebp + 038h]
mov edx, dword ptr ds:[_ZN19CPedGroupMembership28ms_fPlayerGroupMaxSeparationE]
imul eax, eax, 02D4h
add esp, 02Ch
push 0
push 0
push 1
push 03F800000h
push 09C4h
add eax, offset unk_c09928
push 07Eh
mov ecx, edi
mov dword ptr [eax + 024h], edx
call near ptr _ZN4CPed3SayEtjfhhh
lea ecx, [esp + 020h]
mov byte ptr [esp + 054h], 1
call near ptr _ZN16CEventGroupEventD2Ev
lea ecx, [esp + 034h]
mov dword ptr [esp + 054h], 0FFFFFFFFh
call near ptr _ZN19CEventScriptCommandD2Ev
jmp short loc_60cc30
loc_60cbe3:
push 0
push 0
push 1
push 03F800000h
push 09C4h
push 07Dh
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
push ebp
lea ecx, [esp + 014h]
call near ptr _CEvent_86D0E0__constructor
mov edi, dword ptr [edi + 047Ch]
push 0
lea eax, [esp + 014h]
push eax
lea ecx, [edi + 068h]
mov dword ptr [esp + 05Ch], 4
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 010h]
mov dword ptr [esp + 054h], ebx
call near ptr _CEvent_86D0E0__destructor
loc_60cc30:
pop esi
pop ebx
loc_60cc32:
mov ecx, dword ptr [esp + 044h]
pop edi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 048h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
