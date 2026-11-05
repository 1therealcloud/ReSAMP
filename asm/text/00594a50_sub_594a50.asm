.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c10IsPtInsideEP5RwV3dfff:near
public sub_594a50
public loc_594a80
public loc_594ac0
public loc_594ad0
public loc_594b3a
public loc_594b3c
public loc_594b46
public loc_594b7e
.text segment byte public use32 'CODE'
sub_594a50:
sub esp, 018h
fld dword ptr [esp + 02Ch]
push ebx
fmul dword ptr [esp + 030h]
push ebp
push edi
xor ebx, ebx
fstp dword ptr [esp + 010h]
xor ebp, ebp
mov dword ptr [esp + 0Ch], 0497423F0h
lea edi, [ecx + 010h]
mov dword ptr [esp + 038h], 8
push esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_594a80:
mov ecx, dword ptr [edi]
test ecx, ecx
je near ptr loc_594b46
push 0
push 0
push 0
lea eax, [esp + 03Ch]
push eax
call near ptr _ZN10Interior_c10IsPtInsideEP5RwV3dfff
test al, al
je near ptr loc_594b46
mov edx, dword ptr [edi]
movsx eax, byte ptr [edx + 040Dh]
test eax, eax
jle near ptr loc_594b46
lea ecx, [edx + 0590h]
mov dword ptr [esp + 018h], ecx
mov esi, eax
nop
loc_594ac0:
cmp dword ptr [esp + 02Ch], -1
je short loc_594ad0
movsx eax, byte ptr [ecx]
cmp eax, dword ptr [esp + 02Ch]
jne short loc_594b3c
loc_594ad0:
mov al, byte ptr [ecx + 1]
test al, al
jne short loc_594b3c
mov eax, dword ptr [ecx + 4]
fld dword ptr [esp + 030h]
mov dword ptr [esp + 01Ch], eax
fsub dword ptr [esp + 01Ch]
mov eax, dword ptr [ecx + 8]
fld dword ptr [esp + 034h]
mov dword ptr [esp + 020h], eax
fsub dword ptr [esp + 020h]
mov eax, dword ptr [ecx + 0Ch]
fld dword ptr [esp + 038h]
mov dword ptr [esp + 024h], eax
fsub dword ptr [esp + 024h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_594b3a
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_594b3a
fstp dword ptr [esp + 010h]
mov ebx, ecx
mov ebp, edx
jmp short loc_594b3c
loc_594b3a:
fstp st(0)
loc_594b3c:
add ecx, 020h
dec esi
jne near ptr loc_594ac0
loc_594b46:
mov eax, dword ptr [esp + 03Ch]
add edi, 4
dec eax
mov dword ptr [esp + 03Ch], eax
jne near ptr loc_594a80
test ebx, ebx
pop esi
je short loc_594b7e
mov ecx, dword ptr [esp + 03Ch]
fld dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 044h]
mov dword ptr [ecx], ebx
pop edi
mov dword ptr [edx], ebp
fstp dword ptr [eax]
pop ebp
mov al, 1
pop ebx
add esp, 018h
ret 020h
loc_594b7e:
pop edi
pop ebp
xor al, al
pop ebx
add esp, 018h
ret 020h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
