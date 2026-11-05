.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CPedGroupMembership12RemoveMemberEi:near
public sub_5fb1d0
public loc_5fb1e0
public loc_5fb1fc
.text segment byte public use32 'CODE'
sub_5fb1d0:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
mov ebx, ecx
push edi
xor esi, esi
lea edi, [ebx + 4]
nop
loc_5fb1e0:
mov eax, dword ptr [edi]
test eax, eax
je short loc_5fb1fc
test ebp, ebp
jle short loc_5fb1fc
cmp byte ptr [eax + 0484h], 2
je short loc_5fb1fc
push esi
mov ecx, ebx
call near ptr _ZN19CPedGroupMembership12RemoveMemberEi
dec ebp
loc_5fb1fc:
inc esi
add edi, 4
cmp esi, 7
jl short loc_5fb1e0
pop edi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h
.text ends
end
