.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CrossProductRK7CVectorS1_:near
extern fOne:byte
extern fZero:byte
public _sub_698990
public loc_6989d0
public loc_698a68
public loc_698a7f
public loc_698a96
public loc_698d05
public loc_698d1b
public loc_698d28
.text segment byte public use32 'CODE'
_sub_698990:
mov eax, dword ptr [esp + 8]
sub esp, 0BCh
push ebx
push ebp
push esi
xor ebp, ebp
test eax, eax
push edi
jle near ptr loc_698d1b
mov esi, dword ptr [esp + 0DCh]
mov edi, dword ptr [esp + 0D0h]
mov ebx, dword ptr [esp + 0D8h]
add esi, 8
add edi, 4
jmp short loc_6989d0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6989d0:
movzx eax, word ptr [edi - 4]
fld dword ptr [esp + 0E0h]
lea eax, [eax + eax*2]
lea ecx, [ebx + eax*4]
fsub dword ptr [ecx]
fld dword ptr [esp + 0E4h]
fsub dword ptr [ecx + 4]
fld dword ptr [esp + 0E8h]
fsub dword ptr [ecx + 8]
fxch st(1)
fmul dword ptr [esi - 4]
fxch st(2)
fmul dword ptr [esi - 8]
faddp st(2), st(0)
fmul dword ptr [esi]
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 0ECh]
fsub dword ptr [ecx]
fld dword ptr [esp + 0F0h]
fsub dword ptr [ecx + 4]
fld dword ptr [esp + 0F4h]
fsub dword ptr [ecx + 8]
fxch st(1)
fmul dword ptr [esi - 4]
fxch st(2)
fmul dword ptr [esi - 8]
faddp st(2), st(0)
fmul dword ptr [esi]
faddp st(1), st(0)
fst dword ptr [esp + 014h]
fmul dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_698d05
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_698a68
fchs
loc_698a68:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_698a7f
fchs
loc_698a7f:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_698a96
fchs
loc_698a96:
fadd st(0), st(1)
movzx eax, word ptr [edi - 2]
lea edx, [eax + eax*2]
fdivp st(2), st(0)
lea eax, [ebx + edx*4]
lea edx, [esp + 0B4h]
fstp st(0)
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fld dword ptr [esp + 0E0h]
fmul st(0), st(1)
fstp dword ptr [esp + 06Ch]
fld dword ptr [esp + 0E4h]
fmul st(0), st(1)
fstp dword ptr [esp + 070h]
fmul dword ptr [esp + 0E8h]
fld dword ptr [esp + 0ECh]
fmul st(0), st(2)
fld dword ptr [esp + 0F0h]
fmul st(0), st(3)
fld dword ptr [esp + 0F4h]
fmul st(0), st(4)
fstp dword ptr [esp + 0A4h]
fxch st(1)
fadd dword ptr [esp + 06Ch]
fstp dword ptr [esp + 018h]
fadd dword ptr [esp + 070h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 0A4h]
fadd st(0), st(1)
fstp dword ptr [esp + 020h]
fstp st(0)
fstp st(0)
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax]
lea eax, [esp + 078h]
fsub dword ptr [ecx]
push eax
fstp dword ptr [esp + 07Ch]
fstp dword ptr [esp + 080h]
fstp dword ptr [esp + 084h]
fld dword ptr [esp + 024h]
fsub dword ptr [ecx + 8]
fld dword ptr [esp + 020h]
fsub dword ptr [ecx + 4]
fld dword ptr [esp + 01Ch]
fsub dword ptr [ecx]
lea ecx, [esp + 04Ch]
push ecx
push edx
fstp dword ptr [esp + 054h]
fstp dword ptr [esp + 058h]
fstp dword ptr [esp + 05Ch]
call near ptr _Z12CrossProductRK7CVectorS1_
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 040h], edx
fld dword ptr [esp + 040h]
fmul dword ptr [esi - 4]
mov dword ptr [esp + 03Ch], ecx
fld dword ptr [esp + 03Ch]
mov dword ptr [esp + 044h], eax
fmul dword ptr [esi - 8]
faddp st(1), st(0)
fld dword ptr [esp + 044h]
fmul dword ptr [esi]
faddp st(1), st(0)
fstp dword ptr [esp + 020h]
movzx eax, word ptr [edi - 2]
lea ecx, [eax + eax*2]
lea eax, [ebx + ecx*4]
movzx ecx, word ptr [edi]
lea edx, [ecx + ecx*2]
lea ecx, [ebx + edx*4]
lea edx, [esp + 0B4h]
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ecx]
lea ecx, [esp + 090h]
fsub dword ptr [eax]
fstp dword ptr [esp + 09Ch]
fstp dword ptr [esp + 0A0h]
fstp dword ptr [esp + 0A4h]
fld dword ptr [esp + 02Ch]
fsub dword ptr [eax + 8]
fld dword ptr [esp + 028h]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 024h]
fsub dword ptr [eax]
lea eax, [esp + 09Ch]
push eax
push ecx
fstp dword ptr [esp + 098h]
push edx
fstp dword ptr [esp + 0A0h]
fstp dword ptr [esp + 0A4h]
call near ptr _Z12CrossProductRK7CVectorS1_
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 040h], edx
fld dword ptr [esp + 040h]
fmul dword ptr [esi - 4]
mov dword ptr [esp + 03Ch], ecx
fld dword ptr [esp + 03Ch]
mov dword ptr [esp + 044h], eax
fmul dword ptr [esi - 8]
add esp, 018h
faddp st(1), st(0)
fld dword ptr [esp + 02Ch]
fmul dword ptr [esi]
faddp st(1), st(0)
fmul dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_698d05
movzx eax, word ptr [edi]
lea ecx, [eax + eax*2]
lea eax, [ebx + ecx*4]
movzx ecx, word ptr [edi - 4]
lea edx, [ecx + ecx*2]
lea ecx, [ebx + edx*4]
lea edx, [esp + 0C0h]
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ecx]
lea ecx, [esp + 060h]
fsub dword ptr [eax]
fstp dword ptr [esp + 054h]
fstp dword ptr [esp + 058h]
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
fld dword ptr [esp + 01Ch]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 018h]
fsub dword ptr [eax]
lea eax, [esp + 054h]
push eax
push ecx
fstp dword ptr [esp + 068h]
push edx
fstp dword ptr [esp + 070h]
fstp dword ptr [esp + 074h]
call near ptr _Z12CrossProductRK7CVectorS1_
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 04Ch], edx
fld dword ptr [esp + 04Ch]
fmul dword ptr [esi - 4]
mov dword ptr [esp + 048h], ecx
fld dword ptr [esp + 048h]
mov dword ptr [esp + 050h], eax
fmul dword ptr [esi - 8]
add esp, 0Ch
faddp st(1), st(0)
fld dword ptr [esp + 044h]
fmul dword ptr [esi]
faddp st(1), st(0)
fmul dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_698d28
loc_698d05:
mov eax, dword ptr [esp + 0D4h]
inc ebp
add edi, 8
add esi, 0Ch
cmp ebp, eax
jl near ptr loc_6989d0
loc_698d1b:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 0BCh
ret
loc_698d28:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 0BCh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
