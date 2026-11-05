.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups9ms_groupsE:byte
extern _ZN19CPedGroupMembership12RemoveMemberEi:near
extern sub_5f7350:near
extern unk_c098e0:byte
public _ZN10CPedGroups8AddGroupEv
public loc_5fb806
public loc_5fb818
public loc_5fb835
public loc_5fb844
.text segment byte public use32 'CODE'
_ZN10CPedGroups8AddGroupEv:
push ebx
or eax, 0FFFFFFFFh
xor ebx, ebx
loc_5fb806:
mov cl, byte ptr [ebx + unk_c098e0]
test cl, cl
je short loc_5fb818
inc ebx
cmp ebx, 8
jl short loc_5fb806
pop ebx
ret
loc_5fb818:
push ebp
push esi
mov esi, ebx
imul esi, esi, 02D4h
add esi, offset _ZN10CPedGroups9ms_groupsE
push edi
mov byte ptr [ebx + unk_c098e0], 1
xor edi, edi
lea ebp, [esi + 0Ch]
loc_5fb835:
cmp dword ptr [ebp], 0
je short loc_5fb844
push edi
lea ecx, [esi + 8]
call near ptr _ZN19CPedGroupMembership12RemoveMemberEi
loc_5fb844:
inc edi
add ebp, 4
cmp edi, 8
jl short loc_5fb835
lea ecx, [esi + 030h]
call near ptr sub_5f7350
pop edi
mov byte ptr [esi + 02D0h], 0
pop esi
pop ebp
mov eax, ebx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
