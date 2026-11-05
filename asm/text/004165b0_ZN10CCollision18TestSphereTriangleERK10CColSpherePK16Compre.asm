.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Magnitude:near
extern CVector__Sub:near
extern _Z12CrossProductRK7CVectorS1_:near
extern fOne:byte
extern fZero:byte
extern unk_858b88:byte
extern unk_858bfc:byte
public _ZN10CCollision18TestSphereTriangleERK10CColSpherePK16CompressedVectorRK12CColTriangleRK17CColTrianglePlane
public loc_416650
public loc_416893
public loc_4168c3
public loc_41690b
public loc_41691b
public loc_416924
public loc_41697e
public loc_4169aa
public loc_4169b9
public loc_416a0c
public loc_416a38
public loc_416a44
public loc_416a4c
public loc_416a61
public loc_416ab5
public loc_416ae4
public loc_416aff
public loc_416b22
public loc_416b2d
public loc_416b31
public loc_416b45
public loc_416b64
public loc_416b68
public loc_416b7e
public loc_416b8c
.text segment byte public use32 'CODE'
_ZN10CCollision18TestSphereTriangleERK10CColSpherePK16CompressedVectorRK12CColTriangleRK17CColTrianglePlane:
sub esp, 0C8h
mov eax, dword ptr [esp + 0D8h]
movsx ecx, word ptr [eax]
movsx edx, word ptr [eax + 2]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
movsx ecx, word ptr [eax + 4]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
movsx edx, word ptr [eax + 6]
fmul dword ptr ds:[unk_858bfc]
push esi
fstp dword ptr [esp + 06Ch]
mov esi, dword ptr [esp + 0D0h]
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], ecx
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [esp + 070h]
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], edx
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 06Ch]
fmul dword ptr [esi]
fld dword ptr [esp + 074h]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fld dword ptr [esp + 070h]
fmul dword ptr [esi + 4]
faddp st(1), st(0)
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b88]
fsubp st(1), st(0)
fst dword ptr [esp + 010h]
fabs
fst dword ptr [esp + 05Ch]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_416650
xor al, al
pop esi
add esp, 0C8h
ret
loc_416650:
mov ecx, dword ptr [esp + 0D8h]
movzx eax, word ptr [ecx]
mov edx, dword ptr [esp + 0D4h]
lea eax, [eax + eax*2]
lea eax, [edx + eax*2]
push ebx
push edi
movsx edi, word ptr [eax]
mov dword ptr [esp + 0Ch], edi
movsx edi, word ptr [eax + 2]
fild dword ptr [esp + 0Ch]
movsx eax, word ptr [eax + 4]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 0Ch], edi
fstp dword ptr [esp + 030h]
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], eax
movzx eax, word ptr [ecx + 2]
lea eax, [eax + eax*2]
fmul dword ptr ds:[unk_858b88]
movsx edi, word ptr [edx + eax*2]
lea eax, [edx + eax*2]
fstp dword ptr [esp + 034h]
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], edi
movsx edi, word ptr [eax + 2]
movsx eax, word ptr [eax + 4]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 038h]
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], edi
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 04Ch]
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], eax
movzx eax, word ptr [ecx + 4]
lea ecx, [eax + eax*2]
fmul dword ptr ds:[unk_858b88]
lea eax, [edx + ecx*2]
movsx edx, word ptr [eax]
movsx ecx, word ptr [eax + 2]
fstp dword ptr [esp + 050h]
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], edx
movsx edx, word ptr [eax + 4]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 054h]
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], ecx
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 058h]
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], edx
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 05Ch]
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 030h]
fld dword ptr [esp + 050h]
fsub dword ptr [esp + 034h]
fld dword ptr [esp + 054h]
fsub dword ptr [esp + 038h]
fst dword ptr [esp + 044h]
fmul dword ptr [esp + 044h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
lea eax, [esp + 074h]
push eax
lea ecx, [esp + 040h]
faddp st(1), st(0)
push ecx
lea edx, [esp + 088h]
push edx
fsqrt
fstp dword ptr [esp + 028h]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 028h]
fstp dword ptr [esp + 01Ch]
fxch st(1)
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp + 048h]
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp + 050h]
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [esp + 064h]
add esp, 0Ch
fsub dword ptr [esp + 030h]
fld dword ptr [esp + 05Ch]
fsub dword ptr [esp + 034h]
fld dword ptr [esp + 060h]
fsub dword ptr [esp + 038h]
fld st(1)
fmul dword ptr [esp + 040h]
fld st(3)
fmul dword ptr [esp + 03Ch]
faddp st(1), st(0)
fld st(1)
fmul dword ptr [esp + 044h]
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
fxch st(2)
fmul dword ptr [esp + 080h]
fld dword ptr [esp + 088h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 084h]
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 028h]
fstp st(1)
fstp st(0)
fld dword ptr [esi]
fsub dword ptr [esp + 030h]
fld dword ptr [esi + 4]
fsub dword ptr [esp + 034h]
fld dword ptr [esi + 8]
fsub dword ptr [esp + 038h]
fld st(2)
fmul dword ptr [esp + 03Ch]
fld st(1)
fmul dword ptr [esp + 044h]
faddp st(1), st(0)
fld st(2)
fmul dword ptr [esp + 040h]
faddp st(1), st(0)
fstp dword ptr [esp + 014h]
fxch st(2)
fmul dword ptr [esp + 080h]
fxch st(2)
fmul dword ptr [esp + 088h]
faddp st(2), st(0)
fmul dword ptr [esp + 084h]
faddp st(1), st(0)
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
xor ecx, ecx
fmul dword ptr [esp + 01Ch]
xor dl, dl
fld dword ptr [esp + 014h]
xor bl, bl
fmul dword ptr ds:[fZero]
fsubp st(1), st(0)
fst dword ptr [esp + 02Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_416893
mov ecx, 1
mov dl, cl
loc_416893:
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 028h]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 06Ch]
fld dword ptr [esp + 070h]
fsub dword ptr [esp + 06Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_4168c3
inc ecx
mov bl, 1
loc_4168c3:
fld dword ptr [esp + 010h]
mov eax, dword ptr [esp + 024h]
fsub dword ptr [esp + 01Ch]
mov dword ptr [esp + 048h], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [esp + 0Ch], eax
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 068h]
fmul dword ptr [esp + 048h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 0Ch]
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_41690b
inc ecx
loc_41690b:
cmp ecx, 3
db 0Fh,087h,050h,02h,00h,00h ; ja 0x416b64
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x416b8c]
dd offset loc_416b8c
loc_41691b:
fld dword ptr [esp + 064h]
jmp near ptr loc_416b68
loc_416924:
test dl, dl
jne near ptr loc_4169b9
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 024h]
fmul dword ptr ds:[fZero]
faddp st(1), st(0)
fdiv dword ptr [esp + 020h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_41697e
lea ecx, [esp + 030h]
fstp st(0)
push ecx
lea edx, [esp + 050h]
push esi
push edx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__Magnitude
jmp near ptr loc_416b68
loc_41697e:
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 1
jne short loc_4169aa
lea eax, [esp + 04Ch]
push eax
lea ecx, [esp + 05Ch]
push esi
push ecx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__Magnitude
jmp near ptr loc_416b68
loc_4169aa:
fld dword ptr [esp + 020h]
fsqrt
fdivr dword ptr [esp + 02Ch]
jmp near ptr loc_416a4c
loc_4169b9:
test bl, bl
jne near ptr loc_416a61
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fdiv dword ptr [esp + 02Ch]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_416a0c
fstp st(0)
lea edx, [esp + 030h]
lea eax, [esp + 08Ch]
jmp near ptr loc_416b31
loc_416a0c:
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 1
jne short loc_416a38
lea ecx, [esp + 058h]
push ecx
lea edx, [esp + 034h]
push esi
push edx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__Magnitude
jmp near ptr loc_416b68
loc_416a38:
fld dword ptr [esp + 06Ch]
fsub dword ptr [esp + 070h]
fld dword ptr [esp + 02Ch]
loc_416a44:
fsqrt
fxch st(1)
fxch st(1)
fdivp st(1), st(0)
loc_416a4c:
fld st(0)
fmulp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fsqrt
jmp near ptr loc_416b68
loc_416a61:
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 068h]
mov dword ptr [esp + 014h], ecx
fld dword ptr [esp + 014h]
mov dword ptr [esp + 010h], eax
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fdiv dword ptr [esp + 0Ch]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_416ab5
fstp st(0)
lea eax, [esp + 0A4h]
jmp short loc_416b2d
loc_416ab5:
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 1
jne short loc_416ae4
lea ecx, [esp + 058h]
push ecx
lea edx, [esp + 0C0h]
push esi
push edx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__Magnitude
jmp near ptr loc_416b68
loc_416ae4:
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 014h]
fsubp st(1), st(0)
fld dword ptr [esp + 0Ch]
jmp near ptr loc_416a44
loc_416aff:
test dl, dl
je short loc_416b22
lea eax, [esp + 058h]
push eax
lea ecx, [esp + 09Ch]
push esi
push ecx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__Magnitude
jmp short loc_416b68
loc_416b22:
test bl, bl
je short loc_416b45
lea eax, [esp + 0B0h]
loc_416b2d:
lea edx, [esp + 04Ch]
loc_416b31:
push edx
push esi
push eax
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__Magnitude
jmp short loc_416b68
loc_416b45:
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 0CCh]
push esi
push edx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__Magnitude
jmp short loc_416b68
loc_416b64:
fld dword ptr [esp + 064h]
loc_416b68:
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 5
jp short loc_416b7e
pop edi
pop ebx
mov al, 1
pop esi
add esp, 0C8h
ret
loc_416b7e:
pop edi
pop ebx
xor al, al
pop esi
add esp, 0C8h
ret
mov edi, edi
loc_416b8c:
dd offset loc_416b7e
dd offset loc_416aff
dd offset loc_416924
dd offset loc_41691b
nop
nop
nop
nop
.text ends
end
