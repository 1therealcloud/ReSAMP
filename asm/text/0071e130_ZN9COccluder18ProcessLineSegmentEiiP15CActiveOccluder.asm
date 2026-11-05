.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15CalcScreenCoorsRK7CVectorPS_PfS3_:near
extern _Z27DoesInfiniteLineTouchScreenffff:near
extern _ZmlRK7CMatrixRK7CVector:near
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_858f14:byte
extern unk_b6fa2c:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c73ca0:byte
extern unk_c73ca4:byte
extern unk_c73ca8:byte
extern unk_c73cac:byte
extern unk_c73cb0:byte
extern unk_c798e0:byte
extern unk_c79940:byte
extern unk_c79944:byte
extern unk_c79950:byte
public _ZN9COccluder18ProcessLineSegmentEiiP15CActiveOccluder
public loc_71e159
public loc_71e184
public loc_71e261
public loc_71e28f
public loc_71e36a
public loc_71e383
public loc_71e387
public loc_71e398
public loc_71e3b7
public loc_71e3bb
public loc_71e3cc
public loc_71e3eb
public loc_71e3ef
public loc_71e400
public loc_71e41f
public loc_71e423
public loc_71e434
public loc_71e49d
public loc_71e563
public loc_71e56e
public loc_71e571
.text segment byte public use32 'CODE'
_ZN9COccluder18ProcessLineSegmentEiiP15CActiveOccluder:
mov eax, dword ptr [esp + 4]
mov cl, byte ptr [eax + unk_c73cb0]
sub esp, 04Ch
test cl, cl
push ebp
mov ebp, dword ptr [esp + 058h]
jne short loc_71e159
mov dl, byte ptr [ebp + unk_c73cb0]
test dl, dl
jne short loc_71e159
mov al, 1
pop ebp
add esp, 04Ch
ret 0Ch
loc_71e159:
push esi
lea esi, [eax + eax*2]
shl esi, 2
test cl, cl
push edi
je short loc_71e184
lea eax, [esi + unk_c79950]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], eax
jmp near ptr loc_71e261
loc_71e184:
push ebx
lea edi, [esi + unk_c798e0]
push edi
lea ecx, [esp + 054h]
push offset unk_b6fa2c
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [eax + 8]
fsub dword ptr ds:[unk_858f14]
lea eax, [ebp + ebp*2]
lea ebx, [eax*4 + unk_c798e0]
push ebx
lea edx, [esp + 060h]
fstp dword ptr [esp + 070h]
push offset unk_b6fa2c
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [eax + 8]
fsub dword ptr ds:[unk_858f14]
fabs
fld dword ptr [esp + 078h]
fabs
fadd st(0), st(1)
fdivp st(1), st(0)
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [esp + 02Ch]
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 030h]
fmul dword ptr [ebx + 8]
fld st(1)
fmul dword ptr [edi]
fld st(2)
fmul dword ptr [edi + 4]
fxch st(3)
fmul dword ptr [edi + 8]
fstp dword ptr [esp + 058h]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 038h]
mov eax, dword ptr [esp + 038h]
fxch st(1)
mov dword ptr [esp + 044h], eax
fadd dword ptr [esp + 030h]
lea eax, [esp + 07Ch]
push eax
lea eax, [esp + 048h]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 05Ch]
mov ecx, dword ptr [esp + 040h]
fadd st(0), st(1)
mov dword ptr [esp + 04Ch], ecx
lea ecx, [esp + 02Ch]
push ecx
fstp dword ptr [esp + 048h]
mov edx, dword ptr [esp + 048h]
mov dword ptr [esp + 054h], edx
fstp st(0)
lea edx, [esp + 034h]
push edx
push eax
call near ptr _Z15CalcScreenCoorsRK7CVectorPS_PfS3_
add esp, 028h
test al, al
pop ebx
je near ptr loc_71e563
loc_71e261:
mov al, byte ptr [ebp + unk_c73cb0]
test al, al
je short loc_71e28f
lea ecx, [ebp + ebp*2]
lea edx, [ecx*4 + unk_c79950]
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 024h], edx
jmp near ptr loc_71e36a
loc_71e28f:
lea esi, [esi + unk_c798e0]
push esi
lea eax, [esp + 050h]
push offset unk_b6fa2c
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [eax + 8]
fsub dword ptr ds:[unk_858f14]
lea ebp, [ebp + ebp*2]
lea edi, [ebp*4 + unk_c798e0]
push edi
lea ecx, [esp + 05Ch]
fstp dword ptr [esp + 06Ch]
push offset unk_b6fa2c
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [eax + 8]
fsub dword ptr ds:[unk_858f14]
fabs
fld dword ptr [esp + 074h]
fabs
fadd st(0), st(1)
fdivp st(1), st(0)
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fld st(0)
fmul dword ptr [edi]
fstp dword ptr [esp + 04Ch]
fld st(0)
fmul dword ptr [edi + 4]
fstp dword ptr [esp + 050h]
fmul dword ptr [edi + 8]
fld st(1)
fmul dword ptr [esi]
fld st(2)
fmul dword ptr [esi + 4]
fxch st(3)
fmul dword ptr [esi + 8]
fstp dword ptr [esp + 06Ch]
fadd dword ptr [esp + 04Ch]
fstp dword ptr [esp + 034h]
mov edx, dword ptr [esp + 034h]
fxch st(1)
mov dword ptr [esp + 058h], edx
fadd dword ptr [esp + 050h]
lea edx, [esp + 078h]
push edx
lea edx, [esp + 05Ch]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 070h]
mov eax, dword ptr [esp + 03Ch]
fadd st(0), st(1)
mov dword ptr [esp + 060h], eax
lea eax, [esp + 028h]
push eax
fstp dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 044h]
mov dword ptr [esp + 068h], ecx
fstp st(0)
lea ecx, [esp + 03Ch]
push ecx
push edx
call near ptr _Z15CalcScreenCoorsRK7CVectorPS_PfS3_
add esp, 028h
test al, al
je near ptr loc_71e563
loc_71e36a:
fld dword ptr ds:[unk_c73cac]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_71e383
fld dword ptr ds:[unk_c73cac]
jmp short loc_71e387
loc_71e383:
fld dword ptr [esp + 010h]
loc_71e387:
fcom dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jnp short loc_71e398
fstp st(0)
fld dword ptr [esp + 01Ch]
loc_71e398:
fstp dword ptr ds:[unk_c73cac]
fld dword ptr ds:[unk_c73ca8]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_71e3b7
fld dword ptr ds:[unk_c73ca8]
jmp short loc_71e3bb
loc_71e3b7:
fld dword ptr [esp + 010h]
loc_71e3bb:
fcom dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
je short loc_71e3cc
fstp st(0)
fld dword ptr [esp + 01Ch]
loc_71e3cc:
fstp dword ptr ds:[unk_c73ca8]
fld dword ptr ds:[unk_c73ca4]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_71e3eb
fld dword ptr ds:[unk_c73ca4]
jmp short loc_71e3ef
loc_71e3eb:
fld dword ptr [esp + 014h]
loc_71e3ef:
fcom dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jnp short loc_71e400
fstp st(0)
fld dword ptr [esp + 020h]
loc_71e400:
fstp dword ptr ds:[unk_c73ca4]
fld dword ptr ds:[unk_c73ca0]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_71e41f
fld dword ptr ds:[unk_c73ca0]
jmp short loc_71e423
loc_71e41f:
fld dword ptr [esp + 014h]
loc_71e423:
fcom dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
je short loc_71e434
fstp st(0)
fld dword ptr [esp + 020h]
loc_71e434:
fstp dword ptr ds:[unk_c73ca0]
mov eax, dword ptr [esp + 010h]
fld dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 014h]
fsub dword ptr [esp + 010h]
mov dword ptr [esp + 05Ch], eax
fld dword ptr [esp + 020h]
mov dword ptr [esp + 060h], ecx
fsub dword ptr [esp + 014h]
fld dword ptr ds:[unk_c79940]
fsub dword ptr [esp + 010h]
fmul st(0), st(1)
fld dword ptr ds:[unk_c79944]
fsub dword ptr [esp + 014h]
fmul st(0), st(3)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_71e49d
fld st(1)
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 014h]
fadd st(0), st(1)
fstp dword ptr [esp + 060h]
fxch st(1)
fchs
fxch st(1)
fchs
loc_71e49d:
fld st(0)
mov esi, dword ptr [esp + 064h]
fmul st(0), st(1)
movsx eax, byte ptr [esi + 07Ah]
fld st(2)
lea edx, [eax + eax*4]
fmul st(0), st(3)
mov ecx, dword ptr [esp + 05Ch]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esi + edx*4 + 010h]
movsx eax, byte ptr [esi + 07Ah]
fld dword ptr ds:[fOne]
lea eax, [eax + eax*4]
lea eax, [esi + eax*4]
fdiv dword ptr [eax + 010h]
mov dword ptr [eax], ecx
movsx eax, byte ptr [esi + 07Ah]
lea edx, [eax + eax*4]
fld st(0)
fmul st(0), st(3)
fstp dword ptr [esp + 064h]
fmul st(0), st(1)
fst dword ptr [esp + 0Ch]
fstp st(2)
fstp st(0)
fld dword ptr [esp + 060h]
fstp dword ptr [esi + edx*4 + 4]
movsx eax, byte ptr [esi + 07Ah]
fld dword ptr [esp + 064h]
mov edx, dword ptr [esp + 0Ch]
lea eax, [eax + eax*4]
push edx
mov edx, dword ptr [esp + 060h]
fstp dword ptr [esi + eax*4 + 8]
movsx eax, byte ptr [esi + 07Ah]
lea ecx, [eax + eax*4]
mov eax, dword ptr [esp + 068h]
push eax
fstp dword ptr [esi + ecx*4 + 0Ch]
mov ecx, dword ptr [esp + 068h]
push ecx
push edx
call near ptr _Z27DoesInfiniteLineTouchScreenffff
add esp, 010h
test al, al
jne short loc_71e56e
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_858b8c]
fsub dword ptr [esp + 05Ch]
fmul dword ptr [esp + 0Ch]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_858b8c]
fsub dword ptr [esp + 060h]
fmul dword ptr [esp + 064h]
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_71e571
loc_71e563:
pop edi
pop esi
mov al, 1
pop ebp
add esp, 04Ch
ret 0Ch
loc_71e56e:
inc byte ptr [esi + 07Ah]
loc_71e571:
pop edi
pop esi
xor al, al
pop ebp
add esp, 04Ch
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
