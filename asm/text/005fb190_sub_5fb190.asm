.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CPedGroupMembership12RemoveMemberEi:near
public sub_5fb190
public loc_5fb1a0
public loc_5fb1b8
public loc_5fb1c0
.text segment byte public use32 'CODE'
sub_5fb190:
push ebx
mov bl, byte ptr [esp + 8]
push ebp
push esi
mov ebp, ecx
push edi
xor esi, esi
lea edi, [ebp + 4]
nop
loc_5fb1a0:
mov eax, dword ptr [edi]
test eax, eax
je short loc_5fb1c0
cmp esi, 7
je short loc_5fb1c0
test bl, bl
je short loc_5fb1b8
cmp byte ptr [eax + 0484h], 2
je short loc_5fb1c0
loc_5fb1b8:
push esi
mov ecx, ebp
call near ptr _ZN19CPedGroupMembership12RemoveMemberEi
loc_5fb1c0:
inc esi
add edi, 4
cmp esi, 8
jl short loc_5fb1a0
pop edi
pop esi
pop ebp
pop ebx
ret 4
.text ends
end
