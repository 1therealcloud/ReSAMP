.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _ceil:near
extern unk_c1a2c0:byte
extern unk_c1a458:byte
extern unk_c1a45c:byte
extern unk_c1a4d8:byte
public sub_69b700
public loc_69b75f
public loc_69b771
public loc_69b787
public loc_69b7a0
public loc_69b7b1
public loc_69b7cd
public loc_69b7dd
public loc_69b7e0
public loc_69b811
public loc_69b813
public loc_69b81e
public loc_69b829
public loc_69b851
.text segment byte public use32 'CODE'
sub_69b700:
sub esp, 084h
push ebx
mov ebx, dword ptr [esp + 08Ch]
push esi
push edi
mov ecx, 01Fh
mov esi, ebx
mov edi, offset unk_c1a4d8
rep movsd
mov eax, dword ptr ds:[unk_c1a4d8]
test eax, eax
je near ptr loc_69b851
or eax, 0FFFFFFFFh
mov ecx, 8
mov edi, offset unk_c1a2c0
rep stosd
fild dword ptr [ebx]
fidiv dword ptr ds:[unk_c1a458]
sub esp, 8
fstp qword ptr [esp]
call near ptr _ceil
add esp, 8
call near ptr __ftol2
cmp eax, 2
jge short loc_69b75f
mov eax, 2
loc_69b75f:
mov esi, dword ptr ds:[unk_c1a458]
test esi, esi
jle short loc_69b771
mov ecx, esi
lea edi, [esp + 018h]
rep stosd
loc_69b771:
cmp dword ptr [ebx], 0
mov dword ptr [esp + 0Ch], 0
jle near ptr loc_69b851
push ebp
mov ebp, dword ptr [esp + 014h]
loc_69b787:
mov eax, dword ptr [ebx]
xor edi, edi
test eax, eax
mov dword ptr [esp + 018h], 0497423FEh
jle near ptr loc_69b829
jmp short loc_69b7a0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_69b7a0:
mov eax, dword ptr [edi*4 + unk_c1a2c0]
test eax, eax
jge short loc_69b81e
xor edx, edx
test esi, esi
jle short loc_69b81e
loc_69b7b1:
mov eax, dword ptr [esp + edx*4 + 01Ch]
test eax, eax
jle short loc_69b813
mov eax, dword ptr [edx*4 + unk_c1a45c]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea esi, [ecx + 030h]
jne short loc_69b7cd
lea esi, [eax + 4]
loc_69b7cd:
mov eax, dword ptr [ebx + edi*4 + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_69b7dd
lea eax, [ecx + 030h]
jmp short loc_69b7e0
loc_69b7dd:
add eax, 4
loc_69b7e0:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fsqrt
fstp st(1)
fcom dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_69b811
fstp dword ptr [esp + 018h]
mov dword ptr [esp + 014h], edi
mov ebp, edx
jmp short loc_69b813
loc_69b811:
fstp st(0)
loc_69b813:
mov esi, dword ptr ds:[unk_c1a458]
inc edx
cmp edx, esi
jl short loc_69b7b1
loc_69b81e:
mov eax, dword ptr [ebx]
inc edi
cmp edi, eax
jl near ptr loc_69b7a0
loc_69b829:
mov eax, dword ptr [esp + 014h]
mov edi, dword ptr [esp + ebp*4 + 01Ch]
mov dword ptr [eax*4 + unk_c1a2c0], ebp
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [ebx]
dec edi
inc eax
cmp eax, ecx
mov dword ptr [esp + ebp*4 + 01Ch], edi
mov dword ptr [esp + 010h], eax
jl near ptr loc_69b787
pop ebp
loc_69b851:
pop edi
pop esi
pop ebx
add esp, 084h
ret
db 090h,090h,090h,090h,090h
.text ends
end
