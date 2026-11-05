.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CPedGroupMembership12RemoveMemberEi:near
public sub_5fb7d0
public loc_5fb7e0
public loc_5fb7f2
.text segment byte public use32 'CODE'
sub_5fb7d0:
push ebx
push esi
lea ebx, [ecx + 8]
push edi
xor esi, esi
lea edi, [ebx + 4]
jmp short loc_5fb7e0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5fb7e0:
cmp dword ptr [edi], 0
je short loc_5fb7f2
cmp esi, 7
je short loc_5fb7f2
push esi
mov ecx, ebx
call near ptr _ZN19CPedGroupMembership12RemoveMemberEi
loc_5fb7f2:
inc esi
add edi, 4
cmp esi, 8
jl short loc_5fb7e0
pop edi
pop esi
pop ebx
ret
db 090h
.text ends
end
