.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZNK19CPedGroupMembership8IsMemberEPK4CPed:near
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern unk_c09928:byte
public _ZNK21CEventAcquaintancePed15AffectsPedGroupEP9CPedGroup
public loc_4af980
public loc_4af995
public loc_4af99d
public loc_4af9b5
public loc_4af9bc
public loc_4af9d4
public loc_4af9f1
public loc_4afa21
.text segment byte public use32 'CODE'
_ZNK21CEventAcquaintancePed15AffectsPedGroupEP9CPedGroup:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_4af980
xor al, al
pop esi
ret 4
loc_4af980:
push ebx
push edi
mov edi, dword ptr [esp + 010h]
lea ebx, [edi + 8]
push eax
mov ecx, ebx
call near ptr _ZNK19CPedGroupMembership8IsMemberEPK4CPed
test al, al
je short loc_4af99d
loc_4af995:
pop edi
pop ebx
xor al, al
pop esi
ret 4
loc_4af99d:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 027h
je short loc_4af9b5
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 026h
jne short loc_4af9bc
loc_4af9b5:
mov eax, dword ptr [esi + 014h]
cmp eax, dword ptr [edi]
je short loc_4af995
loc_4af9bc:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 027h
je short loc_4af9d4
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 026h
jne short loc_4afa21
loc_4af9d4:
mov ecx, ebx
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
test eax, eax
je short loc_4af9f1
mov ecx, ebx
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
mov ecx, eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_4af995
loc_4af9f1:
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [eax + 0480h]
add esp, 4
push ecx
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership8IsMemberEPK4CPed
test al, al
jne near ptr loc_4af995
loc_4afa21:
pop edi
pop ebx
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
