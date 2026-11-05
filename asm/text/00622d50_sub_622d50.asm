.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZNK19CPedGroupMembership9GetMemberEi:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK7CWeapon11IsTypeMeleeEv:near
public sub_622d50
public loc_622d80
public loc_622dcc
public loc_622dd8
public loc_622ddb
public loc_622e16
public loc_622e18
public loc_622e30
.text segment byte public use32 'CODE'
sub_622d50:
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 010h]
push esi
xor esi, esi
push ebx
mov dword ptr [esp + 0Ch], 07F7FFFFFh
mov dword ptr [esp + 010h], esi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je near ptr loc_622e30
push ebp
push edi
xor edi, edi
lea ebp, [eax + 8]
nop
loc_622d80:
push edi
mov ecx, ebp
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov esi, eax
test esi, esi
je near ptr loc_622e18
cmp esi, ebx
je near ptr loc_622e18
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
lea ecx, [eax + esi*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
jne short loc_622e18
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_622e18
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_622dcc
lea ecx, [esi + 4]
loc_622dcc:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_622dd8
add eax, 030h
jmp short loc_622ddb
loc_622dd8:
lea eax, [ebx + 4]
loc_622ddb:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_622e16
fstp dword ptr [esp + 010h]
mov dword ptr [esp + 014h], esi
jmp short loc_622e18
loc_622e16:
fstp st(0)
loc_622e18:
inc edi
cmp edi, 8
jl near ptr loc_622d80
mov eax, dword ptr [esp + 014h]
pop edi
pop ebp
pop esi
pop ebx
add esp, 8
ret 4
loc_622e30:
mov eax, esi
pop esi
pop ebx
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
