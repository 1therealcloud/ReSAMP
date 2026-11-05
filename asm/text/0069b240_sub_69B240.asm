.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_69B1B0:near
extern fOne:byte
extern fZero:byte
extern unk_c1a2c0:byte
extern unk_c1a2e0:byte
extern unk_c1a318:byte
extern unk_c1a324:byte
extern unk_c1a43c:byte
extern unk_c1a4d8:byte
extern unk_c1a4dc:byte
public _sub_69B240
public loc_69b2c2
public loc_69b2e1
public loc_69b321
public loc_69b334
public loc_69b337
public loc_69b35c
public loc_69b37b
public loc_69b37d
public loc_69b3d0
public loc_69b405
public loc_69b417
public loc_69b44c
public loc_69b469
public loc_69b480
public loc_69b490
public loc_69b4f2
public loc_69b510
public loc_69b537
public loc_69b595
public loc_69b59f
.text segment byte public use32 'CODE'
_sub_69B240:
sub esp, 0184h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 0194h]
push edi
xor eax, eax
mov ecx, 6
lea edi, [esp + 017Ch]
mov dword ptr [esp + 058h], 0
rep stosd
mov ecx, 01Fh
mov edi, offset unk_c1a4d8
rep movsd
mov ebp, dword ptr ds:[unk_c1a4d8]
test ebp, ebp
je near ptr loc_69b59f
fld dword ptr ds:[fZero]
mov ebx, dword ptr ds:[unk_c1a318]
test ebx, ebx
fld dword ptr ds:[fZero]
fld dword ptr ds:[fZero]
mov dword ptr [esp + 014h], eax
fst dword ptr [esp + 030h]
mov dword ptr [esp + 018h], eax
fld dword ptr [esp + 014h]
mov dword ptr [esp + 01Ch], eax
jle short loc_69b2e1
fld dword ptr [esp + 018h]
mov eax, offset unk_c1a324
fld dword ptr [esp + 01Ch]
mov ecx, ebx
loc_69b2c2:
fxch st(2)
add eax, 0Ch
dec ecx
fadd dword ptr [eax - 014h]
fxch st(2)
fxch st(1)
fadd dword ptr [eax - 010h]
fxch st(1)
fadd dword ptr [eax - 0Ch]
jne short loc_69b2c2
fstp dword ptr [esp + 01Ch]
fstp dword ptr [esp + 018h]
loc_69b2e1:
fild dword ptr ds:[unk_c1a318]
xor esi, esi
test ebp, ebp
fstp dword ptr [esp + 020h]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 020h]
fxch st(1)
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 01Ch]
fstp st(0)
jle short loc_69b37b
mov edi, dword ptr [esp + 058h]
lea eax, [esp + 064h]
loc_69b321:
mov ecx, dword ptr [esi*4 + unk_c1a4dc]
mov edx, dword ptr [ecx + 014h]
test edx, edx
je short loc_69b334
lea ecx, [edx + 030h]
jmp short loc_69b337
loc_69b334:
add ecx, 4
loc_69b337:
cmp edi, 018h
jge short loc_69b35c
lea edx, [edi + edi*2]
mov edi, dword ptr [ecx]
lea edx, [esp + edx*4 + 05Ch]
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], ecx
mov edi, dword ptr [esp + 058h]
inc edi
mov dword ptr [esp + 058h], edi
loc_69b35c:
fxch st(2)
inc esi
fadd dword ptr [eax - 8]
add eax, 0Ch
cmp esi, ebp
fxch st(2)
fxch st(1)
fadd dword ptr [eax - 010h]
fxch st(1)
fadd dword ptr [eax - 0Ch]
jl short loc_69b321
fstp dword ptr [esp + 030h]
jmp short loc_69b37d
loc_69b37b:
fstp st(0)
loc_69b37d:
test ebx, ebx
fild dword ptr ds:[unk_c1a4d8]
fstp dword ptr [esp + 024h]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 024h]
fst dword ptr [esp + 010h]
fmul st(0), st(2)
fstp dword ptr [esp + 028h]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 02Ch]
fstp st(0)
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 010h]
mov dword ptr [esp + 010h], 0
fstp dword ptr [esp + 030h]
fld dword ptr ds:[fZero]
fld dword ptr [esp + 010h]
jle short loc_69b405
mov eax, offset unk_c1a324
mov ecx, ebx
mov edi, edi
loc_69b3d0:
fld dword ptr [eax - 8]
add eax, 0Ch
dec ecx
fsub dword ptr [esp + 014h]
fld dword ptr [eax - 010h]
fsub dword ptr [esp + 018h]
fld dword ptr [eax - 0Ch]
fsub dword ptr [esp + 01Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
faddp st(1), st(0)
jne short loc_69b3d0
loc_69b405:
test ebp, ebp
fdiv dword ptr [esp + 020h]
fstp dword ptr [esp + 010h]
jle short loc_69b44c
lea eax, [esp + 064h]
mov ecx, ebp
loc_69b417:
fld dword ptr [eax - 8]
add eax, 0Ch
dec ecx
fsub dword ptr [esp + 028h]
fld dword ptr [eax - 010h]
fsub dword ptr [esp + 02Ch]
fld dword ptr [eax - 0Ch]
fsub dword ptr [esp + 030h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
faddp st(1), st(0)
jne short loc_69b417
loc_69b44c:
fdiv dword ptr [esp + 024h]
fld dword ptr ds:[fOne]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_69b469
mov dword ptr [esp + 010h], 03F800000h
loc_69b469:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_69b480
fstp st(0)
fld dword ptr ds:[fOne]
loc_69b480:
test ebp, ebp
jle short loc_69b4f2
fdivr dword ptr [esp + 010h]
lea eax, [esp + 05Ch]
mov ecx, ebp
mov edi, edi
loc_69b490:
fld dword ptr [eax]
mov edx, eax
fsub dword ptr [esp + 028h]
add eax, 0Ch
dec ecx
fld dword ptr [eax - 8]
fsub dword ptr [esp + 02Ch]
fld dword ptr [eax - 4]
fsub dword ptr [esp + 030h]
fstp dword ptr [esp + 048h]
fxch st(1)
fmul st(0), st(2)
fstp dword ptr [esp + 04Ch]
fmul st(0), st(1)
fld dword ptr [esp + 048h]
fmul st(0), st(2)
fld dword ptr [esp + 04Ch]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 034h]
mov esi, dword ptr [esp + 034h]
fxch st(1)
mov dword ptr [edx], esi
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 038h]
mov esi, dword ptr [esp + 038h]
fadd dword ptr [esp + 01Ch]
mov dword ptr [edx + 4], esi
fstp dword ptr [esp + 03Ch]
mov esi, dword ptr [esp + 03Ch]
mov dword ptr [edx + 8], esi
jne short loc_69b490
loc_69b4f2:
test ebp, ebp
fstp st(0)
mov dword ptr [esp + 024h], 0497423FEh
jle near ptr loc_69b59f
mov dword ptr [esp + 020h], ebp
mov bl, 1
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_69b510:
or eax, 0FFFFFFFFh
mov ecx, 7
mov edi, offset unk_c1a2e0
rep stosd
xor eax, eax
mov ecx, 6
mov edi, offset unk_c1a43c
rep stosd
mov dword ptr [esp + 010h], eax
xor esi, esi
lea edi, [esp + 05Ch]
loc_69b537:
lea eax, [esp + 010h]
push eax
sub esp, 0Ch
mov ecx, edi
mov eax, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
call near ptr _sub_69B1B0
add esp, 010h
mov dword ptr [esi*4 + unk_c1a2e0], eax
inc esi
add edi, 0Ch
cmp esi, ebp
mov byte ptr [eax + unk_c1a43c], bl
jl short loc_69b537
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_69b595
mov edx, dword ptr [esp + 010h]
mov ecx, ebp
mov esi, offset unk_c1a2e0
mov edi, offset unk_c1a2c0
rep movsd
mov dword ptr [esp + 024h], edx
loc_69b595:
dec dword ptr [esp + 020h]
jne near ptr loc_69b510
loc_69b59f:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0184h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
