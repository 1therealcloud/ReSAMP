.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern dummy_5FE9C0:near
extern sub_601c90:near
public sub_603af0
public loc_603b5a
public loc_603ba5
public loc_603bd0
public loc_603bda
.text segment byte public use32 'CODE'
sub_603af0:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
mov ebp, dword ptr [ebx + 0598h]
cmp ebp, 6
push esi
push edi
je near ptr loc_603bda
cmp ebp, 012h
je near ptr loc_603bda
cmp ebp, 013h
je near ptr loc_603bda
mov ecx, ebx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_603bda
cmp byte ptr [ebx + 0484h], 2
je near ptr loc_603bda
mov edi, dword ptr [esp + 018h]
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
push edi
je short loc_603b5a
mov ecx, dword ptr [ebx + 047Ch]
call near ptr sub_601c90
neg al
pop edi
pop esi
pop ebp
pop ebx
sbb eax, eax
inc eax
ret
loc_603b5a:
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je short loc_603ba5
lea esi, [eax + 8]
mov ecx, esi
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
test eax, eax
je short loc_603ba5
mov ecx, esi
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
mov ecx, eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_603ba5
mov edi, dword ptr [ebx + 047Ch]
mov ecx, esi
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
push eax
mov ecx, edi
call near ptr sub_601c90
neg al
pop edi
pop esi
pop ebp
pop ebx
sbb eax, eax
inc eax
ret
loc_603ba5:
push ebp
call near ptr dummy_5FE9C0
add esp, 4
test al, al
je short loc_603bd0
mov edi, dword ptr [edi + 0598h]
push edi
call near ptr dummy_5FE9C0
add esp, 4
test al, al
je short loc_603bd0
cmp ebp, edi
jne short loc_603bd0
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_603bd0:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret
loc_603bda:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
