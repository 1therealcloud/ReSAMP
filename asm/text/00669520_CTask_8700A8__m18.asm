.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Sub:near
extern sub_5f3970:near
extern unk_86fc74:byte
public CTask_8700A8__m18
public loc_66955a
public loc_66955d
public loc_669575
public loc_6695dc
public loc_6695ec
public loc_6695ef
public loc_669618
public loc_66961c
.text segment byte public use32 'CODE'
CTask_8700A8__m18:
sub esp, 0Ch
push ebx
push ebp
mov ebp, dword ptr [esp + 020h]
test ebp, ebp
push esi
push edi
mov ebx, ecx
je near ptr loc_669618
mov eax, dword ptr [ebx + 038h]
mov ecx, dword ptr [ebx + 030h]
mov edx, dword ptr [ecx]
inc eax
cmp eax, edx
je near ptr loc_669618
mov edx, dword ptr [ebp]
mov ecx, ebp
call dword ptr [edx + 4]
dec eax
je short loc_66955a
sub eax, 037h
je short loc_66955a
xor esi, esi
jmp short loc_66955d
loc_66955a:
mov esi, dword ptr [ebp + 014h]
loc_66955d:
mov ecx, dword ptr [ebx + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
sub eax, 0384h
je short loc_669575
sub eax, 01Ah
jne near ptr loc_669618
loc_669575:
mov edi, dword ptr [ebx + 8]
test edi, edi
je near ptr loc_669618
test esi, esi
je near ptr loc_669618
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_86fc74]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_669618
mov ecx, dword ptr [edi + 018h]
mov edx, ecx
push edx
lea eax, [edi + 0Ch]
push eax
push esi
mov dword ptr [esp + 034h], ecx
call near ptr sub_5f3970
add esp, 0Ch
test al, al
je short loc_669618
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_6695dc
lea ecx, [esi + 4]
loc_6695dc:
mov esi, dword ptr [esp + 020h]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6695ec
add eax, 030h
jmp short loc_6695ef
loc_6695ec:
lea eax, [esi + 4]
loc_6695ef:
push ecx
push eax
lea ecx, [esp + 018h]
push ecx
call near ptr CVector__Sub
fld dword ptr [eax + 4]
fld dword ptr [eax]
add esp, 0Ch
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [edi + 018h]
jmp short loc_66961c
loc_669618:
mov esi, dword ptr [esp + 020h]
loc_66961c:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ecx]
push ebp
push eax
push esi
call dword ptr [edx + 018h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
