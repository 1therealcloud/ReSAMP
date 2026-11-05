.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern _ZNK19CPedGroupMembership9GetMemberEi:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern unk_863a3c:byte
public sub_69c850
public loc_69c8a0
public loc_69c8d0
public loc_69c8f8
public loc_69c904
public loc_69c907
public loc_69c934
public loc_69c93a
public loc_69c950
public loc_69c962
public loc_69c975
public loc_69c989
public loc_69c99f
public loc_69c9b5
public loc_69c9cb
public loc_69c9e1
public loc_69c9f7
public loc_69ca0d
public loc_69ca40
public loc_69ca69
public loc_69ca8c
public loc_69ca90
public loc_69caa9
public loc_69caba
public loc_69cac0
public loc_69cade
.text segment byte public use32 'CODE'
sub_69c850:
sub esp, 0108h
push ebx
push ebp
xor eax, eax
push esi
push edi
mov edi, dword ptr [esp + 0124h]
mov ecx, 8
rep stosd
mov eax, 07F7FFFFFh
mov ecx, 040h
lea edi, [esp + 018h]
rep stosd
mov eax, dword ptr [esp + 011Ch]
mov ecx, dword ptr [esp + 0120h]
add eax, 8
add ecx, 8
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 010h], ecx
xor ebp, ebp
jmp short loc_69c8a0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_69c8a0:
mov ecx, dword ptr [esp + 014h]
push ebp
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov ebx, eax
test ebx, ebx
je near ptr loc_69c93a
mov ecx, ebx
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_69c93a
mov ecx, ebx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_69c93a
xor edi, edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_69c8d0:
mov ecx, dword ptr [esp + 010h]
push edi
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov esi, eax
test esi, esi
je short loc_69c934
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_69c934
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_69c8f8
lea ecx, [esi + 4]
loc_69c8f8:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_69c904
add eax, 030h
jmp short loc_69c907
loc_69c904:
lea eax, [ebx + 4]
loc_69c907:
fld dword ptr [eax]
lea edx, [edi + ebp*8]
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
fstp dword ptr [esp + edx*4 + 018h]
fstp st(0)
fstp st(0)
fstp st(0)
loc_69c934:
inc edi
cmp edi, 8
jl short loc_69c8d0
loc_69c93a:
inc ebp
cmp ebp, 8
jl near ptr loc_69c8a0
mov ebx, 8
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_69c950:
fld dword ptr ds:[unk_863a3c]
or esi, 0FFFFFFFFh
or edi, 0FFFFFFFFh
xor edx, edx
lea ecx, [esp + 01Ch]
loc_69c962:
fcom dword ptr [ecx - 4]
fnstsw ax
test ah, 041h
jne short loc_69c975
fstp st(0)
mov esi, edx
fld dword ptr [ecx - 4]
xor edi, edi
loc_69c975:
fcom dword ptr [ecx]
fnstsw ax
test ah, 041h
jne short loc_69c989
fstp st(0)
mov esi, edx
fld dword ptr [ecx]
mov edi, 1
loc_69c989:
fcom dword ptr [ecx + 4]
fnstsw ax
test ah, 041h
jne short loc_69c99f
fstp st(0)
mov esi, edx
fld dword ptr [ecx + 4]
mov edi, 2
loc_69c99f:
fcom dword ptr [ecx + 8]
fnstsw ax
test ah, 041h
jne short loc_69c9b5
fstp st(0)
mov esi, edx
fld dword ptr [ecx + 8]
mov edi, 3
loc_69c9b5:
fcom dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_69c9cb
fstp st(0)
mov esi, edx
fld dword ptr [ecx + 0Ch]
mov edi, 4
loc_69c9cb:
fcom dword ptr [ecx + 010h]
fnstsw ax
test ah, 041h
jne short loc_69c9e1
fstp st(0)
mov esi, edx
fld dword ptr [ecx + 010h]
mov edi, 5
loc_69c9e1:
fcom dword ptr [ecx + 014h]
fnstsw ax
test ah, 041h
jne short loc_69c9f7
fstp st(0)
mov esi, edx
fld dword ptr [ecx + 014h]
mov edi, 6
loc_69c9f7:
fcom dword ptr [ecx + 018h]
fnstsw ax
test ah, 041h
jne short loc_69ca0d
fstp st(0)
mov esi, edx
fld dword ptr [ecx + 018h]
mov edi, 7
loc_69ca0d:
inc edx
add ecx, 020h
cmp edx, 8
jl near ptr loc_69c962
test esi, esi
fstp st(0)
jl short loc_69ca69
test edi, edi
jl short loc_69ca69
mov eax, esi
shl eax, 5
lea eax, [esp + eax*1 + 018h]
lea ecx, [esp + edi*4 + 018h]
mov edx, 8
jmp short loc_69ca40
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_69ca40:
mov dword ptr [eax], 07F7FFFFFh
mov dword ptr [ecx], 07F7FFFFFh
add eax, 4
add ecx, 020h
dec edx
jne short loc_69ca40
mov ecx, dword ptr [esp + 010h]
push edi
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov ecx, dword ptr [esp + 0124h]
mov dword ptr [ecx + esi*4], eax
loc_69ca69:
dec ebx
jne near ptr loc_69c950
mov ebx, dword ptr [esp + 010h]
mov ecx, ebx
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
mov edi, eax
test edi, edi
je short loc_69ca8c
mov ecx, edi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
jne short loc_69caba
loc_69ca8c:
xor esi, esi
mov edi, edi
loc_69ca90:
push esi
mov ecx, ebx
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov edi, eax
test edi, edi
je short loc_69caa9
mov ecx, edi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
jne short loc_69caba
loc_69caa9:
inc esi
cmp esi, 7
jl short loc_69ca90
pop edi
pop esi
pop ebp
pop ebx
add esp, 0108h
ret
loc_69caba:
xor esi, esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_69cac0:
mov ecx, dword ptr [esp + 014h]
push esi
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
test eax, eax
je short loc_69cade
mov eax, dword ptr [esp + 0124h]
cmp dword ptr [eax + esi*4], 0
jne short loc_69cade
mov dword ptr [eax + esi*4], edi
loc_69cade:
inc esi
cmp esi, 8
jl short loc_69cac0
pop edi
pop esi
pop ebp
pop ebx
add esp, 0108h
ret
db 090h
.text ends
end
