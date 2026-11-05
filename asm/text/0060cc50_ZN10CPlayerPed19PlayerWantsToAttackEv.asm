.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CObject__isTargetable:near
extern _ZN10CPedGroups9ms_groupsE:byte
extern _ZN11CTagManager5IsTagEPK7CEntity:near
extern _ZN21CPedGroupIntelligence31ReportAllBarScriptTasksFinishedEv:near
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv:near
extern sub_5f7cc0:near
extern sub_60c5f0:near
extern unk_c09924:byte
extern unk_c09928:byte
extern unk_c09950:byte
public _ZN10CPlayerPed19PlayerWantsToAttackEv
public loc_60ccb8
public loc_60ccbc
public loc_60cccb
public loc_60ccee
public loc_60ccf5
public loc_60cd15
public loc_60cd16
.text segment byte public use32 'CODE'
_ZN10CPlayerPed19PlayerWantsToAttackEv:
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv
cmp eax, 1
jl near ptr loc_60cd16
mov eax, dword ptr [edi + 0480h]
mov eax, dword ptr [eax + 038h]
imul eax, eax, 02D4h
mov cl, byte ptr [eax + unk_c09924]
test cl, cl
je near ptr loc_60cd16
push esi
lea ecx, [eax + unk_c09950]
call near ptr _ZN21CPedGroupIntelligence31ReportAllBarScriptTasksFinishedEv
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
mov esi, dword ptr [edi + 071Ch]
je short loc_60ccb8
test esi, esi
jne short loc_60ccbc
mov esi, dword ptr [edi + 079Ch]
loc_60ccb8:
test esi, esi
je short loc_60ccee
loc_60ccbc:
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 3
jne short loc_60cccb
mov eax, esi
jmp short loc_60ccf5
loc_60cccb:
push esi
call near ptr _ZN11CTagManager5IsTagEPK7CEntity
add esp, 4
test al, al
jne short loc_60cd15
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 4
jne short loc_60ccee
mov ecx, esi
call near ptr CObject__isTargetable
test al, al
jne short loc_60cd15
loc_60ccee:
mov ecx, edi
call near ptr sub_60c5f0
loc_60ccf5:
test eax, eax
je short loc_60cd15
push eax
mov eax, dword ptr [edi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
push edi
add ecx, offset _ZN10CPedGroups9ms_groupsE
call near ptr sub_5f7cc0
loc_60cd15:
pop esi
loc_60cd16:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
