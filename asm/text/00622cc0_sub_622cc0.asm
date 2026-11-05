.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern _ZNK19CPedGroupMembership9GetMemberEi:near
extern _ZNK4CPed7IsAliveEv:near
extern unk_c09928:byte
public sub_622cc0
public loc_622cf1
public loc_622cf8
public loc_622d00
public loc_622d26
public loc_622d2c
public loc_622d33
.text segment byte public use32 'CODE'
sub_622cc0:
push ebx
push ebp
mov ebx, ecx
mov ecx, dword ptr [ebx + 0Ch]
push esi
xor ebp, ebp
test ecx, ecx
push edi
jl short loc_622d33
imul ecx, ecx, 02D4h
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
mov esi, eax
test esi, esi
je short loc_622cf8
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_622cf8
loc_622cf1:
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
ret
loc_622cf8:
xor edi, edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_622d00:
mov ecx, dword ptr [ebx + 0Ch]
imul ecx, ecx, 02D4h
push edi
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov esi, eax
test esi, esi
je short loc_622d26
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
jne short loc_622cf1
loc_622d26:
inc edi
cmp edi, 7
jl short loc_622d00
loc_622d2c:
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
ret
loc_622d33:
mov ecx, dword ptr [ebx + 010h]
test ecx, ecx
je short loc_622d2c
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_622d2c
mov eax, dword ptr [ebx + 010h]
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
