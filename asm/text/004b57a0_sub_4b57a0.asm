.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z:near
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern _ZNK19CPedGroupMembership9GetMemberEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern sub_4abac0:near
extern sub_606f80:near
public sub_4b57a0
public loc_4b57de
public loc_4b57e5
public loc_4b57fb
public loc_4b57ff
public loc_4b584c
public loc_4b5852
public loc_4b58cc
public loc_4b58ce
.text segment byte public use32 'CODE'
sub_4b57a0:
sub esp, 8
push edi
mov edi, ecx
cmp word ptr [edi + 0Eh], 0C8h
jne near ptr loc_4b58ce
mov eax, dword ptr [edi]
push ebp
push esi
call dword ptr [eax + 4]
mov ebp, dword ptr [esp + 018h]
add ebp, 8
mov ecx, ebp
mov dword ptr [esp + 0Ch], eax
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
mov esi, eax
test esi, esi
je short loc_4b57de
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4b57de
xor esi, esi
loc_4b57de:
push ebx
xor ebx, ebx
test esi, esi
jne short loc_4b57ff
loc_4b57e5:
cmp ebx, 7
jge short loc_4b57fb
push ebx
mov ecx, ebp
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov esi, eax
inc ebx
test esi, esi
je short loc_4b57e5
jmp short loc_4b57ff
loc_4b57fb:
test esi, esi
je short loc_4b584c
loc_4b57ff:
push esi
push edi
call near ptr sub_4abac0
mov ecx, dword ptr [esi + 046Ch]
add esp, 8
push -1
push 012Ch
shr ecx, 8
and cl, 1
push 06A4h
mov byte ptr [esp + 020h], cl
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 028h]
push 04B0h
push edx
push eax
mov eax, dword ptr [esp + 028h]
push eax
push ecx
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
mov ecx, eax
call near ptr sub_606f80
mov word ptr [edi + 0Eh], ax
jmp short loc_4b5852
loc_4b584c:
mov word ptr [edi + 0Eh], 0C8h
loc_4b5852:
cmp word ptr [edi + 0Eh], 0C8h
pop ebx
jne short loc_4b58cc
mov ecx, ebp
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
test eax, eax
je short loc_4b58cc
mov ecx, ebp
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
mov ecx, eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4b58cc
mov ecx, ebp
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
mov esi, eax
push esi
push edi
call near ptr sub_4abac0
mov edx, dword ptr [esi + 046Ch]
add esp, 8
push -1
push 012Ch
shr edx, 8
and dl, 1
push 06A4h
mov byte ptr [esp + 01Ch], dl
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 018h]
push 04B0h
push ecx
push eax
mov eax, dword ptr [esp + 030h]
push edx
push eax
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
mov ecx, eax
call near ptr sub_606f80
mov word ptr [edi + 0Eh], ax
loc_4b58cc:
pop esi
pop ebp
loc_4b58ce:
pop edi
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
