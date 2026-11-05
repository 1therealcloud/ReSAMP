.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPlayerCommand__ctor:near
extern CEventPlayerCommand__dtor:near
extern _ZN10CPedGroups9ms_groupsE:byte
extern _ZN16CEventGroupEventC2EP4CPedP6CEvent:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN21CPedGroupIntelligence27SetDefaultTaskAllocatorTypeEi:near
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN6CEventnwEj:near
extern _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv:near
extern _ZNK22CEventEditableResponse11WillRespondEv:near
extern __vt__CEventPlayerCommandToGroup:byte
extern __vt__CEventPlayerCommandToGroupGather:byte
extern _eh_handler_60a1d0:near
extern sub_4b57a0:near
extern sub_5fb010:near
extern unk_85862c:byte
extern unk_858b3c:byte
extern unk_c09924:byte
extern unk_c09928:byte
extern unk_c09950:byte
public _ZN10CPlayerPed31TellGroupToStartFollowingPlayerEbbb
public loc_60a206
public loc_60a216
public loc_60a23a
public loc_60a2eb
public loc_60a2ed
public loc_60a338
public loc_60a351
public loc_60a3c7
public loc_60a3dd
public loc_60a3e4
public loc_60a3f2
public loc_60a408
public loc_60a40f
public loc_60a41d
public loc_60a422
public loc_60a424
public loc_60a429
public loc_60a42a
.text segment byte public use32 'CODE'
_ZN10CPlayerPed31TellGroupToStartFollowingPlayerEbbb:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_60a1d0
push eax
mov dword ptr fs:[0], esp
sub esp, 030h
push ebx
mov bl, byte ptr [esp + 044h]
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 034h]
test ch, 2
je short loc_60a206
test bl, bl
je near ptr loc_60a42a
loc_60a206:
mov ecx, dword ptr [eax + 034h]
test ch, 4
je short loc_60a216
test bl, bl
jne near ptr loc_60a42a
loc_60a216:
mov cl, byte ptr [esp + 050h]
test cl, cl
jne short loc_60a23a
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv
test eax, eax
je near ptr loc_60a42a
loc_60a23a:
mov eax, dword ptr [esi + 0480h]
mov eax, dword ptr [eax + 038h]
imul eax, eax, 02D4h
mov byte ptr [eax + unk_c09924], bl
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
push edi
push 5
add ecx, offset unk_c09950
call near ptr _ZN21CPedGroupIntelligence27SetDefaultTaskAllocatorTypeEi
test bl, bl
je near ptr loc_60a351
push 0
push 0
lea ecx, [esp + 028h]
call near ptr CEventPlayerCommand__ctor
mov dword ptr [esp + 020h], offset __vt__CEventPlayerCommandToGroup
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add ecx, offset _ZN10CPedGroups9ms_groupsE
push ecx
lea ecx, [esp + 024h]
mov dword ptr [esp + 048h], 0
call near ptr sub_4b57a0
lea ecx, [esp + 020h]
call near ptr _ZNK22CEventEditableResponse11WillRespondEv
test al, al
je short loc_60a338
push 01Ch
call near ptr _ZN6CEventnwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 04Ch], edi
test edi, edi
mov byte ptr [esp + 044h], 1
je short loc_60a2eb
push 0
push 2
mov ecx, edi
call near ptr CEventPlayerCommand__ctor
mov dword ptr [edi], offset __vt__CEventPlayerCommandToGroupGather
mov eax, edi
jmp short loc_60a2ed
loc_60a2eb:
xor eax, eax
loc_60a2ed:
movsx ecx, word ptr [esp + 02Eh]
push eax
mov word ptr [eax + 0Eh], cx
push esi
lea ecx, [esp + 014h]
mov byte ptr [esp + 04Ch], 0
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
lea edx, [esp + 0Ch]
push edx
add ecx, offset unk_c09950
mov byte ptr [esp + 048h], 2
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 0Ch]
mov byte ptr [esp + 044h], 0
call near ptr _ZN16CEventGroupEventD2Ev
loc_60a338:
lea ecx, [esp + 020h]
mov dword ptr [esp + 044h], 0FFFFFFFFh
mov dword ptr [esp + 020h], offset __vt__CEventPlayerCommandToGroup
call near ptr CEventPlayerCommand__dtor
loc_60a351:
mov al, byte ptr [esp + 050h]
test al, al
je near ptr loc_60a429
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv
mov edi, eax
test edi, edi
jle near ptr loc_60a429
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add ecx, offset _ZN10CPedGroups9ms_groupsE
call near ptr sub_5fb010
test bl, bl
push 0
push 0
push 0
push 03F800000h
push 0
je short loc_60a40f
cmp edi, 1
fcom dword ptr ds:[unk_858b3c]
fnstsw ax
jg short loc_60a3e4
test ah, 5
jp short loc_60a3c7
fstp st(0)
push 09Ch
jmp short loc_60a422
loc_60a3c7:
fcomp dword ptr ds:[unk_85862c]
mov ecx, esi
fnstsw ax
test ah, 5
jp short loc_60a3dd
push 09Ah
jmp short loc_60a424
loc_60a3dd:
push 098h
jmp short loc_60a424
loc_60a3e4:
test ah, 5
jp short loc_60a3f2
fstp st(0)
push 09Bh
jmp short loc_60a422
loc_60a3f2:
fcomp dword ptr ds:[unk_85862c]
mov ecx, esi
fnstsw ax
test ah, 5
jp short loc_60a408
push 099h
jmp short loc_60a424
loc_60a408:
push 097h
jmp short loc_60a424
loc_60a40f:
cmp edi, 1
fstp st(0)
jg short loc_60a41d
push 0A0h
jmp short loc_60a422
loc_60a41d:
push 09Fh
loc_60a422:
mov ecx, esi
loc_60a424:
call near ptr _ZN4CPed3SayEtjfhhh
loc_60a429:
pop edi
loc_60a42a:
mov ecx, dword ptr [esp + 038h]
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 03Ch
ret 0Ch
db 090h,090h,090h
.text ends
end
