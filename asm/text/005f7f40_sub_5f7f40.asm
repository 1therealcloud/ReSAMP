.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK19CPedGroupMembership8IsMemberEPK4CPed:near
extern unk_c098e0:byte
extern unk_c09928:byte
extern unk_c0afc8:byte
public sub_5f7f40
public loc_5f7f60
public loc_5f7f70
public loc_5f7f82
public loc_5f7f8e
public loc_5f7f9d
public loc_5f7fa4
.text segment byte public use32 'CODE'
sub_5f7f40:
push ebx
mov ebx, dword ptr [esp + 8]
test ebx, ebx
push ebp
push esi
push edi
je short loc_5f7f9d
mov ebp, dword ptr [esp + 018h]
test ebp, ebp
je short loc_5f7f9d
xor edi, edi
mov esi, offset unk_c09928
jmp short loc_5f7f60
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5f7f60:
mov al, byte ptr [edi + unk_c098e0]
test al, al
je short loc_5f7f8e
xor eax, eax
lea ecx, [esi + 4]
nop
loc_5f7f70:
cmp dword ptr [ecx], ebx
je short loc_5f7f82
inc eax
add ecx, 4
cmp eax, 7
jl short loc_5f7f70
cmp dword ptr [esi + 020h], ebx
jne short loc_5f7f8e
loc_5f7f82:
push ebp
mov ecx, esi
call near ptr _ZNK19CPedGroupMembership8IsMemberEPK4CPed
test al, al
jne short loc_5f7fa4
loc_5f7f8e:
add esi, 02D4h
inc edi
cmp esi, offset unk_c0afc8
jl short loc_5f7f60
loc_5f7f9d:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_5f7fa4:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
