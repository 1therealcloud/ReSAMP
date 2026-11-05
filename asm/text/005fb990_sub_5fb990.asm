.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CPedGroupMembership12RemoveMemberEi:near
public sub_5fb990
public loc_5fb9a0
public loc_5fb9ad
.text segment byte public use32 'CODE'
sub_5fb990:
push ebx
push esi
mov ebx, ecx
push edi
xor esi, esi
lea edi, [ebx + 4]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5fb9a0:
cmp dword ptr [edi], 0
je short loc_5fb9ad
push esi
mov ecx, ebx
call near ptr _ZN19CPedGroupMembership12RemoveMemberEi
loc_5fb9ad:
inc esi
add edi, 4
cmp esi, 8
jl short loc_5fb9a0
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
