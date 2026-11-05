.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern _ZNK19CPedGroupMembership9GetMemberEi:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern fZero:byte
extern sub_5f7f40:near
extern unk_c09928:byte
public sub_622450
public loc_6224b0
public loc_6224be
public loc_6224d0
public loc_622539
public loc_622545
public loc_622548
public loc_62259a
public loc_62259c
public loc_6225b5
public loc_6225c1
public loc_6225db
.text segment byte public use32 'CODE'
sub_622450:
sub esp, 8
mov al, byte ptr [esp + 010h]
push ebx
push ebp
push esi
mov esi, ecx
mov ebp, dword ptr [esi + 0Ch]
imul ebp, ebp, 02D4h
xor ebx, ebx
add ebp, offset unk_c09928
test al, al
push edi
mov edi, dword ptr [esp + 01Ch]
mov dword ptr [esp + 010h], ebx
jne short loc_6224be
push edi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
cmp eax, ebx
je short loc_6224be
lea ecx, [eax + 8]
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
cmp eax, ebx
je short loc_6224be
cmp eax, edi
je short loc_6224be
mov ecx, dword ptr [eax + 071Ch]
cmp ecx, ebx
mov dword ptr [esp + 010h], ecx
je short loc_6224b0
mov cl, byte ptr [ecx + 036h]
and cl, 7
cmp cl, 3
je short loc_6224be
loc_6224b0:
push 1
push eax
mov ecx, esi
call near ptr sub_622450
mov dword ptr [esp + 010h], eax
loc_6224be:
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 01Ch], 07F7FFFFFh
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6224d0:
push ebx
mov ecx, ebp
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov esi, eax
test esi, esi
je near ptr loc_6225c1
cmp esi, dword ptr [esp + 010h]
je near ptr loc_6225c1
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je near ptr loc_6225c1
fld dword ptr [esi + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6225c1
cmp esi, edi
je near ptr loc_6225c1
push edi
push esi
call near ptr sub_5f7f40
add esp, 8
test al, al
jne near ptr loc_6225c1
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_622539
lea ecx, [edi + 4]
loc_622539:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_622545
add eax, 030h
jmp short loc_622548
loc_622545:
lea eax, [esi + 4]
loc_622548:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 020h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 020h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_6225c1
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6225b5
mov eax, dword ptr [esi + 0480h]
test eax, eax
je short loc_62259a
mov eax, dword ptr [eax]
jmp short loc_62259c
loc_62259a:
xor eax, eax
loc_62259c:
mov cl, byte ptr [eax + 018h]
test cl, cl
jbe short loc_6225b5
cmp dword ptr [edi + 0598h], 6
je short loc_6225b5
cmp byte ptr [edi + 0484h], 1
je short loc_6225c1
loc_6225b5:
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 014h], esi
loc_6225c1:
inc ebx
cmp ebx, 8
jl near ptr loc_6224d0
mov eax, dword ptr [esp + 014h]
test eax, eax
pop edi
pop esi
pop ebp
pop ebx
jne short loc_6225db
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
loc_6225db:
add esp, 8
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
