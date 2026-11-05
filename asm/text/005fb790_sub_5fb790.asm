.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CPedGroupMembership12RemoveMemberEi:near
extern sub_5f7350:near
public sub_5fb790
public loc_5fb7a0
public loc_5fb7ad
.text segment byte public use32 'CODE'
sub_5fb790:
push ebx
push ebp
push esi
mov ebp, ecx
lea ebx, [ebp + 8]
push edi
xor esi, esi
lea edi, [ebx + 4]
mov edi, edi
loc_5fb7a0:
cmp dword ptr [edi], 0
je short loc_5fb7ad
push esi
mov ecx, ebx
call near ptr _ZN19CPedGroupMembership12RemoveMemberEi
loc_5fb7ad:
inc esi
add edi, 4
cmp esi, 8
jl short loc_5fb7a0
lea ecx, [ebp + 030h]
call near ptr sub_5f7350
pop edi
pop esi
mov byte ptr [ebp + 02D0h], 0
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
