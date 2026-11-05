.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CPedGroupMembership12RemoveMemberEi:near
public sub_5fb210
public loc_5fb220
public loc_5fb22d
public loc_5fb231
.text segment byte public use32 'CODE'
sub_5fb210:
push esi
mov esi, dword ptr [esp + 8]
xor eax, eax
lea edx, [ecx + 4]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5fb220:
cmp esi, dword ptr [edx]
je short loc_5fb231
inc eax
add edx, 4
cmp eax, 8
jl short loc_5fb220
loc_5fb22d:
pop esi
ret 4
loc_5fb231:
cmp eax, -1
je short loc_5fb22d
pop esi
mov dword ptr [esp + 4], eax
jmp near ptr _ZN19CPedGroupMembership12RemoveMemberEi
.text ends
end
