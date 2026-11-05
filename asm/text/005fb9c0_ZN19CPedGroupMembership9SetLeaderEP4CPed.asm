.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CPedGroupMembership12RemoveMemberEi:near
extern _ZN19CPedGroupMembership21GetObjectForPedToHoldEv:near
extern _ZN4CPed21GiveObjectToPedToHoldEih:near
extern sub_5f6ae0:near
public _ZN19CPedGroupMembership9SetLeaderEP4CPed
public loc_5fb9d3
public loc_5fb9e2
public loc_5fb9e6
public loc_5fb9f5
public loc_5fba02
public loc_5fba12
public loc_5fba51
.text segment byte public use32 'CODE'
_ZN19CPedGroupMembership9SetLeaderEP4CPed:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
test edi, edi
mov esi, ecx
je short loc_5fba02
lea edx, [esi + 4]
xor eax, eax
mov ecx, edx
loc_5fb9d3:
cmp dword ptr [ecx], edi
je short loc_5fb9e2
inc eax
add ecx, 4
cmp eax, 7
jl short loc_5fb9d3
jmp short loc_5fba02
loc_5fb9e2:
xor eax, eax
mov ecx, edx
loc_5fb9e6:
cmp edi, dword ptr [ecx]
je short loc_5fb9f5
inc eax
add ecx, 4
cmp eax, 8
jl short loc_5fb9e6
jmp short loc_5fba02
loc_5fb9f5:
cmp eax, -1
je short loc_5fba02
push eax
mov ecx, esi
call near ptr _ZN19CPedGroupMembership12RemoveMemberEi
loc_5fba02:
mov eax, dword ptr [esi + 020h]
test eax, eax
je short loc_5fba12
push 7
mov ecx, esi
call near ptr _ZN19CPedGroupMembership12RemoveMemberEi
loc_5fba12:
push 7
push edi
mov ecx, esi
call near ptr sub_5f6ae0
mov eax, dword ptr [esi]
mov cl, byte ptr [eax + 02D0h]
test cl, cl
jne short loc_5fba51
movsx ecx, byte ptr [edi + 0718h]
imul ecx, ecx, 01Ch
mov eax, dword ptr [ecx + edi*1 + 05A0h]
test eax, eax
jne short loc_5fba51
call near ptr _ZN19CPedGroupMembership21GetObjectForPedToHoldEv
cmp eax, -1
je short loc_5fba51
push 1
push eax
mov ecx, edi
call near ptr _ZN4CPed21GiveObjectToPedToHoldEih
loc_5fba51:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
