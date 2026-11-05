.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern fOne:byte
extern fZero:byte
extern sub_5430a0:near
extern sub_543220:near
extern unk_8cd7c4:byte
extern unk_8cd7c8:byte
extern unk_8cd7cc:byte
public _ZN9CPhysical13ApplyFrictionEPS_fR9CColPoint
public loc_545b1e
public loc_545b2f
public loc_545bb9
public loc_545e18
public loc_545e1a
public loc_545e31
public loc_545ee0
public loc_546152
public loc_546154
public loc_54616b
public loc_5461eb
public loc_546217
public loc_546310
public loc_546572
public loc_546574
public loc_54658b
public loc_54660d
public loc_54664b
public loc_546657
public loc_546659
public loc_54665b
.text segment byte public use32 'CODE'
_ZN9CPhysical13ApplyFrictionEPS_fR9CColPoint:
sub esp, 07Ch
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 040h]
shr eax, 4
and eax, 1
push edi
mov edi, dword ptr [esp + 090h]
mov cl, 010h
je near ptr loc_545bb9
test byte ptr [edi + 040h], cl
je near ptr loc_545bb9
mov eax, dword ptr [esp + 098h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fld dword ptr [edi + 04Ch]
fmul dword ptr [eax + 018h]
fld dword ptr [edi + 048h]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fld dword ptr [edi + 044h]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fld st(1)
fmul dword ptr [eax + 010h]
fld st(2)
fmul dword ptr [eax + 014h]
fxch st(3)
fmul dword ptr [eax + 018h]
fstp dword ptr [esp + 07Ch]
fld dword ptr [esi + 044h]
fsub st(0), st(1)
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 048h]
fsub st(0), st(3)
fstp dword ptr [esp + 024h]
fstp st(2)
fstp st(1)
fld dword ptr [esi + 04Ch]
fsub dword ptr [esp + 07Ch]
fstp dword ptr [esp + 028h]
fld st(0)
fmul dword ptr [eax + 010h]
fstp dword ptr [esp + 050h]
fld st(0)
fmul dword ptr [eax + 014h]
fstp dword ptr [esp + 054h]
fmul dword ptr [eax + 018h]
fld dword ptr [edi + 044h]
fsub dword ptr [esp + 050h]
fld dword ptr [edi + 048h]
fsub dword ptr [esp + 054h]
fld dword ptr [edi + 04Ch]
fsub st(0), st(3)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 010h]
fld st(2)
fmul st(0), st(3)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
mov eax, dword ptr [edi + 08Ch]
mov dword ptr [esp + 018h], eax
fstp st(4)
fstp st(0)
fstp st(0)
fstp st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 010h]
fld dword ptr [esp + 020h]
fmul st(0), st(1)
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 024h]
fmul st(0), st(1)
fstp dword ptr [esp + 054h]
fmul dword ptr [esp + 028h]
fld dword ptr [esi + 08Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 01Ch]
fld st(1)
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fadd st(0), st(2)
fdivp st(1), st(0)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_546657
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 010h]
fmulp st(1), st(0)
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 01Ch]
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 094h]
fchs
fstp dword ptr [esp + 010h]
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_545b1e
fstp st(0)
fld dword ptr [esp + 010h]
loc_545b1e:
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_545b2f
fstp st(0)
fld dword ptr [esp + 010h]
loc_545b2f:
fld dword ptr [esp + 050h]
sub esp, 0Ch
fmul st(0), st(1)
mov ecx, esp
fstp dword ptr [esp + 050h]
mov edx, dword ptr [esp + 050h]
fld dword ptr [esp + 060h]
mov dword ptr [ecx], edx
fmul st(0), st(1)
fstp dword ptr [esp + 054h]
mov eax, dword ptr [esp + 054h]
fld st(1)
fmul st(0), st(1)
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 058h]
mov edx, dword ptr [esp + 058h]
fstp st(0)
mov dword ptr [ecx + 8], edx
fld dword ptr [esp + 05Ch]
mov ecx, esi
fmul dword ptr [esp + 024h]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 060h]
fmul dword ptr [esp + 024h]
fstp dword ptr [esp + 048h]
fmul dword ptr [esp + 024h]
fstp dword ptr [esp + 04Ch]
call near ptr sub_5430a0
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 03Ch]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, edi
call near ptr sub_5430a0
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 07Ch
ret 0Ch
loc_545bb9:
test eax, eax
je near ptr loc_545ee0
mov dl, byte ptr [edi + 036h]
and dl, 7
cmp dl, 2
je near ptr loc_54665b
mov ebx, dword ptr [esp + 098h]
mov eax, dword ptr [edi + 014h]
fld dword ptr [ebx]
fsub dword ptr [eax + 030h]
add eax, 030h
sub esp, 0Ch
fstp dword ptr [esp + 038h]
mov ebp, dword ptr [esp + 038h]
fld dword ptr [ebx + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 03Ch]
fld dword ptr [ebx + 8]
mov ecx, dword ptr [esp + 03Ch]
fsub dword ptr [eax + 8]
mov eax, esp
mov dword ptr [eax], ebp
mov dword ptr [eax + 4], ecx
fstp dword ptr [esp + 040h]
mov edx, dword ptr [esp + 040h]
mov dword ptr [eax + 8], edx
lea eax, [esp + 050h]
push eax
mov ecx, edi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
fld dword ptr [ebx + 018h]
fmul dword ptr [esi + 04Ch]
fld dword ptr [ebx + 014h]
fmul dword ptr [esi + 048h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ebx + 010h]
faddp st(1), st(0)
fld dword ptr [esp + 048h]
fmul dword ptr [ebx + 014h]
fld dword ptr [esp + 04Ch]
fmul dword ptr [ebx + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 044h]
fmul dword ptr [ebx + 010h]
faddp st(1), st(0)
fld st(1)
fmul dword ptr [ebx + 010h]
fld st(2)
fmul dword ptr [ebx + 014h]
fxch st(3)
fmul dword ptr [ebx + 018h]
fstp dword ptr [esp + 07Ch]
fld dword ptr [esi + 044h]
fsub st(0), st(1)
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 048h]
fsub st(0), st(3)
fstp dword ptr [esp + 024h]
fstp st(2)
fstp st(1)
fld dword ptr [esi + 04Ch]
fsub dword ptr [esp + 07Ch]
fstp dword ptr [esp + 028h]
fld st(0)
fmul dword ptr [ebx + 010h]
fstp dword ptr [esp + 050h]
fld st(0)
fmul dword ptr [ebx + 014h]
fstp dword ptr [esp + 054h]
fmul dword ptr [ebx + 018h]
fld dword ptr [esp + 044h]
fsub dword ptr [esp + 050h]
fld dword ptr [esp + 048h]
fsub dword ptr [esp + 054h]
fld dword ptr [esp + 04Ch]
fsub st(0), st(3)
mov ecx, dword ptr [esi + 08Ch]
fld dword ptr [esp + 028h]
mov eax, dword ptr [edi + 014h]
fmul dword ptr [esp + 028h]
lea edx, [edi + 0A4h]
fld dword ptr [esp + 024h]
push edx
fmul dword ptr [esp + 028h]
mov dword ptr [esp + 01Ch], ecx
push eax
lea ecx, [esp + 064h]
faddp st(1), st(0)
push ecx
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 01Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(4)
fstp st(0)
fstp st(0)
fstp st(0)
fstp dword ptr [esp + 028h]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 01Ch]
fld dword ptr [esp + 02Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 030h]
fmul st(0), st(1)
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 034h]
fmul st(0), st(1)
fstp dword ptr [esp + 04Ch]
fstp st(0)
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [esp + 038h]
lea edx, [esp + 044h]
fsub dword ptr [esp + 068h]
push edx
lea eax, [esp + 060h]
push eax
fstp dword ptr [esp + 064h]
lea ecx, [esp + 094h]
fld dword ptr [esp + 044h]
push ecx
fsub dword ptr [esp + 078h]
fstp dword ptr [esp + 06Ch]
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 07Ch]
fstp dword ptr [esp + 070h]
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
add esp, 018h
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fdiv dword ptr [edi + 090h]
fld dword ptr ds:[fOne]
fdiv dword ptr [edi + 08Ch]
faddp st(1), st(0)
fdivr dword ptr ds:[fOne]
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 01Ch]
fmul st(0), st(1)
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fld st(1)
fadd dword ptr [esp + 018h]
fdivp st(1), st(0)
fld dword ptr [esp + 010h]
fsub st(0), st(1)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_546657
fld dword ptr [esp + 010h]
fsubr st(0), st(1)
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 010h]
fsub dword ptr [esp + 01Ch]
fmulp st(1), st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 094h]
fst dword ptr [esp + 094h]
fchs
fld dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_545e18
fstp dword ptr [esp + 010h]
jmp short loc_545e1a
loc_545e18:
fstp st(0)
loc_545e1a:
fcom dword ptr [esp + 094h]
fnstsw ax
test ah, 041h
jne short loc_545e31
fstp st(0)
fld dword ptr [esp + 094h]
loc_545e31:
fld dword ptr [esp + 038h]
sub esp, 0Ch
fmul dword ptr [esp + 01Ch]
mov edx, esp
fstp dword ptr [esp + 05Ch]
mov eax, dword ptr [esp + 05Ch]
fld dword ptr [esp + 048h]
mov dword ptr [edx], eax
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 060h]
fmul dword ptr [esp + 01Ch]
mov dword ptr [edx + 4], ecx
mov ecx, esi
fstp dword ptr [esp + 064h]
fld dword ptr [esp + 044h]
mov eax, dword ptr [esp + 064h]
fmul st(0), st(1)
mov dword ptr [edx + 8], eax
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 048h]
fmul st(0), st(1)
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 04Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 058h]
fstp st(0)
call near ptr sub_5430a0
test byte ptr [edi + 040h], 4
jne near ptr loc_54664b
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 034h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], ebp
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 050h]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esp + 054h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 064h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, edi
call near ptr sub_543220
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 07Ch
ret 0Ch
loc_545ee0:
test byte ptr [edi + 040h], cl
je near ptr loc_546217
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 2
je near ptr loc_54665b
mov ebx, dword ptr [esp + 098h]
mov eax, dword ptr [esi + 014h]
fld dword ptr [ebx]
fsub dword ptr [eax + 030h]
add eax, 030h
sub esp, 0Ch
mov ecx, esp
fstp dword ptr [esp + 038h]
mov ebp, dword ptr [esp + 038h]
fld dword ptr [ebx + 4]
mov dword ptr [ecx], ebp
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 03Ch]
fld dword ptr [ebx + 8]
mov edx, dword ptr [esp + 03Ch]
fsub dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
fstp dword ptr [esp + 040h]
mov eax, dword ptr [esp + 040h]
mov dword ptr [ecx + 8], eax
lea ecx, [esp + 050h]
push ecx
mov ecx, esi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
fld dword ptr [esp + 048h]
fmul dword ptr [ebx + 014h]
fld dword ptr [esp + 04Ch]
fmul dword ptr [ebx + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 044h]
fmul dword ptr [ebx + 010h]
faddp st(1), st(0)
fld dword ptr [edi + 04Ch]
fmul dword ptr [ebx + 018h]
fld dword ptr [edi + 048h]
fmul dword ptr [ebx + 014h]
faddp st(1), st(0)
fld dword ptr [ebx + 010h]
fmul dword ptr [edi + 044h]
faddp st(1), st(0)
fld st(1)
fmul dword ptr [ebx + 010h]
fld st(2)
fmul dword ptr [ebx + 014h]
fxch st(3)
fmul dword ptr [ebx + 018h]
fstp dword ptr [esp + 07Ch]
fld dword ptr [esp + 044h]
fsub st(0), st(1)
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 048h]
fsub st(0), st(3)
fstp dword ptr [esp + 024h]
fstp st(2)
fstp st(1)
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 07Ch]
fstp dword ptr [esp + 028h]
fld st(0)
fmul dword ptr [ebx + 010h]
fstp dword ptr [esp + 05Ch]
fld st(0)
fmul dword ptr [ebx + 014h]
fstp dword ptr [esp + 060h]
fmul dword ptr [ebx + 018h]
fld dword ptr [edi + 044h]
fsub dword ptr [esp + 05Ch]
fld dword ptr [edi + 048h]
fsub dword ptr [esp + 060h]
fld dword ptr [edi + 04Ch]
fsub st(0), st(3)
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 020h]
lea edx, [esi + 0A4h]
fmul dword ptr [esp + 020h]
push edx
fld dword ptr [esp + 02Ch]
push eax
fmul dword ptr [esp + 030h]
lea ecx, [esp + 070h]
push ecx
faddp st(1), st(0)
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 01Ch]
fld st(2)
fmul st(0), st(3)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(4)
fstp st(0)
fstp st(0)
fstp st(0)
fstp dword ptr [esp + 028h]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 01Ch]
fld dword ptr [esp + 02Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 030h]
fmul st(0), st(1)
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 034h]
fmul st(0), st(1)
fstp dword ptr [esp + 04Ch]
fstp st(0)
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [esp + 038h]
lea edx, [esp + 044h]
fsub dword ptr [esp + 074h]
push edx
lea eax, [esp + 06Ch]
push eax
fstp dword ptr [esp + 070h]
lea ecx, [esp + 094h]
fld dword ptr [esp + 044h]
push ecx
fsub dword ptr [esp + 084h]
fstp dword ptr [esp + 078h]
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 088h]
fstp dword ptr [esp + 07Ch]
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
add esp, 018h
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
mov edx, dword ptr [edi + 08Ch]
fmul st(0), st(4)
mov dword ptr [esp + 014h], edx
faddp st(1), st(0)
fdiv dword ptr [esi + 090h]
fld dword ptr ds:[fOne]
fdiv dword ptr [esi + 08Ch]
faddp st(1), st(0)
fdivr dword ptr ds:[fOne]
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 01Ch]
fld st(1)
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fadd st(0), st(2)
fdivp st(1), st(0)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_546659
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 010h]
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 01Ch]
fmul dword ptr [esp + 014h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 094h]
fst dword ptr [esp + 094h]
fchs
fld dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_546152
fstp dword ptr [esp + 010h]
jmp short loc_546154
loc_546152:
fstp st(0)
loc_546154:
fcom dword ptr [esp + 094h]
fnstsw ax
test ah, 041h
jne short loc_54616b
fstp st(0)
fld dword ptr [esp + 094h]
loc_54616b:
fld dword ptr [esp + 038h]
mov al, byte ptr [esi + 040h]
test al, 4
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 03Ch]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 038h]
fmul st(0), st(1)
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 03Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 040h]
fmul st(0), st(1)
fstp dword ptr [esp + 04Ch]
fstp st(0)
jne short loc_5461eb
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 034h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ebp
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [esp + 060h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 070h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr sub_543220
loc_5461eb:
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 048h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 058h]
mov dword ptr [edx + 4], ecx
mov ecx, edi
mov dword ptr [edx + 8], eax
call near ptr sub_5430a0
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 07Ch
ret 0Ch
loc_546217:
mov ebx, dword ptr [esp + 098h]
mov eax, dword ptr [esi + 014h]
fld dword ptr [ebx]
fsub dword ptr [eax + 030h]
add eax, 030h
sub esp, 0Ch
mov ecx, esp
fstp dword ptr [esp + 044h]
mov ebp, dword ptr [esp + 044h]
fld dword ptr [ebx + 4]
mov dword ptr [ecx], ebp
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 048h]
fld dword ptr [ebx + 8]
mov edx, dword ptr [esp + 048h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [edi + 014h]
add eax, 030h
mov dword ptr [ecx + 4], edx
fstp dword ptr [esp + 04Ch]
fld dword ptr [ebx]
fsub dword ptr [eax]
fstp dword ptr [esp + 02Ch]
fld dword ptr [ebx + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 030h]
fld dword ptr [ebx + 8]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [ecx + 8], eax
lea ecx, [esp + 050h]
push ecx
fstp dword ptr [esp + 038h]
mov ecx, esi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 034h]
mov dword ptr [edx + 4], ecx
lea ecx, [esp + 05Ch]
push ecx
mov ecx, edi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical8GetSpeedE7CVector
fld dword ptr [esp + 048h]
fmul dword ptr [ebx + 014h]
fld dword ptr [esp + 04Ch]
fmul dword ptr [ebx + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 044h]
fmul dword ptr [ebx + 010h]
faddp st(1), st(0)
fld dword ptr [esp + 054h]
fmul dword ptr [ebx + 014h]
fld dword ptr [esp + 058h]
fmul dword ptr [ebx + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 050h]
fmul dword ptr [ebx + 010h]
faddp st(1), st(0)
fstp dword ptr [esp + 018h]
fld st(0)
fabs
fld dword ptr ds:[unk_8cd7cc]
fmul dword ptr ds:[unk_8cd7c8]
fcompp
fnstsw ax
test ah, 041h
jne short loc_546310
fld dword ptr ds:[unk_8cd7c4]
fmul dword ptr [esp + 094h]
fstp dword ptr [esp + 094h]
loc_546310:
fld st(0)
fmul dword ptr [ebx + 010h]
fld st(1)
fmul dword ptr [ebx + 014h]
fxch st(2)
fmul dword ptr [ebx + 018h]
fstp dword ptr [esp + 088h]
fld dword ptr [esp + 044h]
fsub st(0), st(1)
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 048h]
fsub st(0), st(2)
fxch st(2)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 088h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 010h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 014h]
fld dword ptr [esp + 018h]
fmul dword ptr [ebx + 018h]
fstp dword ptr [esp + 088h]
fld dword ptr [esp + 050h]
fsub st(0), st(2)
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 054h]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esp + 058h]
fsub dword ptr [esp + 088h]
fld dword ptr [esp + 068h]
fmul dword ptr [esp + 068h]
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 044h]
fmul dword ptr [esp + 044h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 010h]
fld dword ptr [esp + 068h]
fmul st(0), st(1)
fstp dword ptr [esp + 02Ch]
fxch st(2)
fmul st(0), st(2)
fstp dword ptr [esp + 030h]
fmul st(0), st(1)
mov eax, dword ptr [esi + 014h]
fstp dword ptr [esp + 034h]
lea edx, [esi + 0A4h]
push edx
fstp st(0)
push eax
lea ecx, [esp + 064h]
push ecx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [esp + 044h]
fsub dword ptr [esp + 068h]
lea edx, [esp + 038h]
push edx
lea eax, [esp + 078h]
fstp dword ptr [esp + 078h]
push eax
fld dword ptr [esp + 050h]
lea ecx, [esp + 094h]
fsub dword ptr [esp + 074h]
push ecx
fstp dword ptr [esp + 084h]
fld dword ptr [esp + 058h]
fsub dword ptr [esp + 07Ch]
fstp dword ptr [esp + 088h]
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
lea edx, [edi + 0A4h]
fld dword ptr [eax]
mov eax, dword ptr [edi + 014h]
fld st(0)
push edx
fmul st(0), st(1)
push eax
fld st(2)
lea ecx, [esp + 094h]
fmul st(0), st(3)
push ecx
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fdiv dword ptr [esi + 090h]
fld dword ptr ds:[fOne]
fdiv dword ptr [esi + 08Ch]
faddp st(1), st(0)
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 03Ch]
fstp st(0)
fstp st(0)
fstp st(0)
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [esp + 044h]
lea edx, [esp + 050h]
fsub dword ptr [esp + 098h]
push edx
lea eax, [esp + 090h]
push eax
fstp dword ptr [esp + 094h]
lea ecx, [esp + 0ACh]
fld dword ptr [esp + 050h]
push ecx
fsub dword ptr [esp + 0A8h]
fstp dword ptr [esp + 09Ch]
fld dword ptr [esp + 058h]
fsub dword ptr [esp + 0ACh]
fstp dword ptr [esp + 0A0h]
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
add esp, 030h
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fdiv dword ptr [edi + 090h]
fld dword ptr ds:[fOne]
fdiv dword ptr [edi + 08Ch]
faddp st(1), st(0)
fdivr dword ptr ds:[fOne]
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 01Ch]
fmul st(0), st(1)
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fld st(1)
fadd dword ptr [esp + 018h]
fdivp st(1), st(0)
fld dword ptr [esp + 010h]
fsub st(0), st(1)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_546657
fld dword ptr [esp + 010h]
fsubr st(0), st(1)
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 010h]
fsub dword ptr [esp + 01Ch]
fmulp st(1), st(0)
fld dword ptr [esp + 094h]
fchs
fld dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_546572
fstp dword ptr [esp + 010h]
jmp short loc_546574
loc_546572:
fstp st(0)
loc_546574:
fcom dword ptr [esp + 094h]
fnstsw ax
test ah, 041h
jne short loc_54658b
fstp st(0)
fld dword ptr [esp + 094h]
loc_54658b:
fld dword ptr [esp + 02Ch]
mov al, byte ptr [esi + 040h]
fmul dword ptr [esp + 010h]
mov bl, 4
db 084h,0C3h ; test bl, al
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 02Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 030h]
fmul st(0), st(1)
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 034h]
fmul st(0), st(1)
fstp dword ptr [esp + 04Ch]
fstp st(0)
jne short loc_54660d
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 040h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebp
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 05Ch]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 060h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 070h]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr sub_543220
loc_54660d:
test byte ptr [edi + 040h], bl
jne short loc_54664b
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 024h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 034h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 050h]
mov edx, dword ptr [esp + 054h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 064h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, edi
call near ptr sub_543220
loc_54664b:
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 07Ch
ret 0Ch
loc_546657:
fstp st(0)
loc_546659:
fstp st(0)
loc_54665b:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 07Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
