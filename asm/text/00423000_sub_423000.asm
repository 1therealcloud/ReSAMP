.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN6CPlane9SetGearUpEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer30m_snPreviousTimeInMillisecondsE:byte
extern _ZN8CGeneral11GetATanOfXYEff:near
extern __CIasin:near
extern _minusPi:byte
extern _twoPi:byte
extern fMinusOne:byte
extern fOne:byte
extern fTrainPlaneLODDistance:byte
extern fZero:byte
extern sub_422f80:near
extern unk_858628:byte
extern unk_85862c:byte
extern unk_858b1c:byte
extern unk_858b34:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858c20:byte
extern unk_858c84:byte
extern unk_858ca0:byte
extern unk_858cac:byte
extern unk_858cb0:byte
extern unk_858cd0:byte
extern unk_858ce8:byte
extern unk_858d00:byte
extern unk_858ee8:byte
extern unk_858f00:byte
extern unk_858f08:byte
extern unk_858f0c:byte
extern unk_858f10:byte
extern unk_858f14:byte
extern unk_858f18:byte
extern unk_858f1c:byte
extern unk_858f20:byte
extern unk_8a5b44:byte
extern unk_8a5b48:byte
extern unk_8a5b4c:byte
extern unk_8a5b50:byte
extern unk_8a5b54:byte
public sub_423000
public loc_423077
public loc_423085
public loc_423089
public loc_4230c0
public loc_4230d3
public loc_4230e0
public loc_4230f3
public loc_423104
public loc_42311d
public loc_423127
public loc_423130
public loc_423135
public loc_423151
public loc_42315f
public loc_42318f
public loc_4231af
public loc_4231b3
public loc_4231b5
public loc_4231bf
public loc_4231c8
public loc_4231e5
public loc_4231f1
public loc_423222
public loc_423228
public loc_423232
public loc_423247
public loc_42324f
public loc_4232cd
public loc_4232d8
public loc_423306
public loc_42331c
public loc_423374
public loc_423391
public loc_42339d
public loc_4233b2
public loc_4233d6
public loc_4233e6
public loc_423400
public loc_423413
public loc_423420
public loc_423433
public loc_423464
public loc_42347b
public loc_423490
public loc_4234b1
public loc_4234c8
public loc_4234e9
public loc_4234eb
public loc_42350c
public loc_423529
public loc_42353c
public loc_423544
public loc_423588
public loc_42358c
public loc_42358e
public loc_4235bd
public loc_4235ca
public loc_4235d2
public loc_4235ed
public loc_4235f3
public loc_423620
public loc_423633
public loc_423640
public loc_423653
public loc_42367e
public loc_423699
public loc_4236be
public loc_4236fa
public loc_423702
public loc_423704
public loc_42371f
public loc_423725
public loc_423740
public loc_42377e
.text segment byte public use32 'CODE'
sub_423000:
mov eax, dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE]
sub esp, 018h
push ebx
push esi
mov esi, dword ptr [esp + 024h]
movzx ecx, word ptr [esi + 020h]
add eax, ecx
xor edx, edx
push edi
mov edi, 03E8h
div edi
mov edi, edx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
lea eax, [ecx + edx*1]
xor edx, edx
mov ecx, 03E8h
div ecx
cmp edx, edi
jae near ptr loc_423232
mov eax, dword ptr [esi + 014h]
mov edx, dword ptr [eax + 014h]
mov eax, dword ptr [eax + 010h]
push edx
push eax
call near ptr _ZN8CGeneral11GetATanOfXYEff
movsx eax, byte ptr [esi + 03BBh]
mov ecx, dword ptr [esi + 09B4h]
add esp, 8
sub eax, 010h
mov dword ptr [esp + 0Ch], ecx
je short loc_423085
dec eax
je short loc_423077
dec eax
jne short loc_423089
fld dword ptr ds:[unk_858ca0]
fadd st(0), st(1)
fstp dword ptr [esp + 0Ch]
jmp short loc_423089
loc_423077:
fld dword ptr ds:[unk_858ca0]
fsubr st(0), st(1)
fstp dword ptr [esp + 0Ch]
jmp short loc_423089
loc_423085:
fst dword ptr [esp + 0Ch]
loc_423089:
fld dword ptr [esi + 09B4h]
mov dword ptr [esi + 09ACh], 043FA0000h
fadd dword ptr ds:[_Pi]
fstp dword ptr [esi + 09B8h]
fsub dword ptr [esp + 0Ch]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_4230d3
jmp short loc_4230c0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_4230c0:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_4230c0
loc_4230d3:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_4230f3
loc_4230e0:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_4230e0
loc_4230f3:
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_423104
fchs
loc_423104:
fcomp dword ptr ds:[unk_858f20]
fnstsw ax
test ah, 5
jp short loc_42311d
fstp st(0)
mov dword ptr [esp + 010h], 0
jmp short loc_423127
loc_42311d:
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esp + 010h]
loc_423127:
xor edi, edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_423130:
mov ebx, 1
loc_423135:
mov eax, ebx
cdq
sub eax, edx
sar eax, 1
test bl, 1
je short loc_423151
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858f1c]
jmp short loc_42315f
loc_423151:
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858f18]
loc_42315f:
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 0Ch]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_42318f
fld dword ptr [esp + 028h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
je short loc_4231af
loc_42318f:
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4231b3
fld dword ptr [esp + 028h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_4231b3
loc_4231af:
mov al, 1
jmp short loc_4231b5
loc_4231b3:
xor al, al
loc_4231b5:
test edi, edi
jne short loc_4231bf
test al, al
jne short loc_4231c8
jmp short loc_4231e5
loc_4231bf:
cmp edi, 1
jne short loc_4231e5
test al, al
jne short loc_4231e5
loc_4231c8:
mov edx, dword ptr [esp + 014h]
push edx
push esi
call near ptr sub_422f80
fcom dword ptr ds:[fTrainPlaneLODDistance]
add esp, 8
fnstsw ax
test ah, 5
jnp short loc_4231f1
fstp st(0)
loc_4231e5:
inc ebx
cmp ebx, 014h
jl near ptr loc_423135
jmp short loc_423228
loc_4231f1:
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858f14]
fadd dword ptr [esi + 09B4h]
fstp dword ptr [esi + 09B8h]
fadd dword ptr [esi + 09B0h]
fcom dword ptr [esi + 09A8h]
fnstsw ax
test ah, 041h
je short loc_423222
fstp st(0)
fld dword ptr [esi + 09A8h]
loc_423222:
fstp dword ptr [esi + 09ACh]
loc_423228:
inc edi
cmp edi, 2
jl near ptr loc_423130
loc_423232:
mov al, byte ptr [esi + 042Ch]
test al, al
jns short loc_423247
mov eax, dword ptr ds:[unk_8a5b54]
mov dword ptr [esp + 028h], eax
jmp short loc_42324f
loc_423247:
mov dword ptr [esp + 028h], 042000000h
loc_42324f:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 010h]
push ecx
push edx
call near ptr _ZN8CGeneral11GetATanOfXYEff
fstp dword ptr [esp + 018h]
mov edi, dword ptr [esi + 014h]
fld dword ptr [edi + 014h]
add esp, 8
fmul dword ptr [esi + 048h]
fld dword ptr [edi + 010h]
fmul dword ptr [esi + 044h]
faddp st(1), st(0)
fmul dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi + 07D4h]
fcomp dword ptr ds:[unk_858d00]
fnstsw ax
test ah, 5
jnp short loc_4232cd
fld dword ptr [esi + 07D8h]
fcomp dword ptr ds:[unk_858d00]
fnstsw ax
test ah, 5
jnp short loc_4232cd
fld dword ptr [esi + 07DCh]
fcomp dword ptr ds:[unk_858d00]
fnstsw ax
test ah, 5
jnp short loc_4232cd
fld dword ptr [esi + 07E0h]
fcomp dword ptr ds:[unk_858d00]
fnstsw ax
test ah, 5
jp short loc_4232d8
loc_4232cd:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 09C0h], eax
loc_4232d8:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub ecx, dword ptr [esi + 09C0h]
cmp ecx, 0FA0h
jbe near ptr loc_423374
mov eax, dword ptr [esi + 09CCh]
xor bl, bl
cmp eax, 03F800000h
je short loc_423306
mov ecx, esi
call near ptr _ZN6CPlane9SetGearUpEv
loc_423306:
fld dword ptr [esi + 04Ch]
mov edi, dword ptr [esi + 014h]
test edi, edi
fmul dword ptr ds:[unk_858628]
lea eax, [edi + 030h]
jne short loc_42331c
lea eax, [esi + 4]
loc_42331c:
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 020h]
fld dword ptr [edi + 018h]
call near ptr __CIasin
fld st(0)
fsub dword ptr [esi + 09BCh]
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmulp st(1), st(0)
fadd st(0), st(1)
fstp dword ptr [esp + 014h]
fstp dword ptr [esi + 09BCh]
fld dword ptr [esi + 09ACh]
fsub dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858f10]
fcom dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 5
jnp short loc_42339d
fstp st(0)
fld dword ptr ds:[unk_858ee8]
jmp short loc_4233b2
loc_423374:
fld dword ptr [esp + 0Ch]
mov bl, 1
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jp short loc_423391
mov dword ptr [esi + 098Ch], 0
jmp short loc_4233e6
loc_423391:
mov dword ptr [esi + 098Ch], 03ECCCCCDh
jmp short loc_4233e6
loc_42339d:
fcom dword ptr ds:[unk_858f0c]
fnstsw ax
test ah, 041h
je short loc_4233b2
fstp st(0)
fld dword ptr ds:[unk_858f0c]
loc_4233b2:
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jp short loc_4233d6
fcom dword ptr ds:[unk_858c84]
fnstsw ax
test ah, 5
jnp short loc_4233d6
fstp st(0)
fld dword ptr ds:[unk_858c84]
loc_4233d6:
fsub dword ptr [esp + 014h]
fmul dword ptr ds:[unk_8a5b50]
fstp dword ptr [esi + 098Ch]
loc_4233e6:
fld dword ptr [esi + 09B8h]
fsub dword ptr [esp + 010h]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_423413
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_423400:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_423400
loc_423413:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_423433
loc_423420:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_423420
loc_423433:
test bl, bl
je short loc_423490
fstp st(0)
fld dword ptr [esi + 09A4h]
fsub dword ptr [esp + 010h]
fchs
fmul dword ptr ds:[unk_85862c]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_423464
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_42347b
loc_423464:
fld dword ptr ds:[fMinusOne]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_42347b
fstp st(0)
fld dword ptr ds:[fMinusOne]
loc_42347b:
fstp dword ptr [esi + 0988h]
mov dword ptr [esi + 0990h], 0
jmp near ptr loc_423704
loc_423490:
fchs
fmul dword ptr ds:[unk_858ce8]
fld dword ptr ds:[unk_858c20]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4234b1
fstp st(0)
fld dword ptr ds:[unk_858c20]
jmp short loc_4234c8
loc_4234b1:
fld dword ptr ds:[unk_858cac]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_4234c8
fstp st(0)
fld dword ptr ds:[unk_858cac]
loc_4234c8:
mov al, byte ptr [esi + 042Ch]
test al, al
jns short loc_423529
fld dword ptr ds:[unk_858cb0]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_42350c
fstp st(0)
fld dword ptr ds:[unk_858cb0]
loc_4234e9:
fld st(0)
loc_4234eb:
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jp short loc_42353c
fmul dword ptr ds:[unk_858b90]
fstp dword ptr [esi + 0988h]
fld dword ptr ds:[fZero]
jmp short loc_423544
loc_42350c:
fld dword ptr ds:[unk_858cd0]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_423529
fstp st(0)
fld dword ptr ds:[unk_858cd0]
fld st(0)
fchs
jmp short loc_4234eb
loc_423529:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4234e9
fld st(0)
fchs
jmp short loc_4234eb
loc_42353c:
fst dword ptr [esi + 0988h]
fchs
loc_423544:
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858f08]
fld dword ptr [esp + 0Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_42358c
fsub dword ptr [esp + 0Ch]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858b8c]
fdivp st(1), st(0)
fsubr dword ptr ds:[fOne]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_423588
fstp st(0)
fld dword ptr ds:[fZero]
loc_423588:
fmulp st(1), st(0)
jmp short loc_42358e
loc_42358c:
fstp st(0)
loc_42358e:
test edi, edi
je short loc_4235ca
fld dword ptr [edi + 4]
fld dword ptr [edi]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fld dword ptr [edi + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4235bd
fmul dword ptr ds:[fMinusOne]
loc_4235bd:
fld dword ptr [edi + 8]
fxch st(1)
fpatan
fstp dword ptr [esp + 028h]
jmp short loc_4235d2
loc_4235ca:
mov dword ptr [esp + 028h], 0
loc_4235d2:
fld dword ptr ds:[fOne]
fcomp dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fnstsw ax
test ah, 041h
jne short loc_4235ed
fld dword ptr ds:[fOne]
jmp short loc_4235f3
loc_4235ed:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
loc_4235f3:
fld dword ptr ds:[unk_8a5b4c]
fdiv st(0), st(1)
fld dword ptr [esp + 028h]
fsub dword ptr [esi + 099Ch]
fmulp st(1), st(0)
fadd dword ptr [esp + 028h]
fsubp st(2), st(0)
fstp st(0)
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_423633
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_423620:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_423620
loc_423633:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_423653
loc_423640:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_423640
loc_423653:
fmul dword ptr ds:[unk_8a5b48]
mov edx, dword ptr [esp + 028h]
mov dword ptr [esi + 099Ch], edx
fcom dword ptr ds:[fOne]
fst dword ptr [esi + 0990h]
fnstsw ax
test ah, 5
jnp short loc_42367e
fstp st(0)
fld dword ptr ds:[fOne]
loc_42367e:
fcom dword ptr ds:[fMinusOne]
fst dword ptr [esi + 0990h]
fnstsw ax
test ah, 041h
je short loc_423699
fstp st(0)
fld dword ptr ds:[fMinusOne]
loc_423699:
fstp dword ptr [esi + 0990h]
fld dword ptr [esi + 098Ch]
fld dword ptr ds:[unk_8a5b44]
fmul dword ptr [esp + 028h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4236be
fchs
loc_4236be:
fadd dword ptr [esi + 098Ch]
fst dword ptr [esp + 028h]
fstp dword ptr [esi + 098Ch]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_423702
fmul dword ptr ds:[unk_858b8c]
mov eax, dword ptr [esp + 028h]
mov dword ptr [esp + 014h], eax
fcom dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
jne short loc_4236fa
fstp st(0)
fld dword ptr [esp + 014h]
loc_4236fa:
fstp dword ptr [esi + 098Ch]
jmp short loc_423704
loc_423702:
fstp st(0)
loc_423704:
fld dword ptr [esi + 098Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_42371f
fld dword ptr [esi + 098Ch]
jmp short loc_423725
loc_42371f:
fld dword ptr ds:[fOne]
loc_423725:
fcom dword ptr ds:[fMinusOne]
fst dword ptr [esi + 098Ch]
fnstsw ax
test ah, 041h
je short loc_423740
fstp st(0)
fld dword ptr ds:[fMinusOne]
loc_423740:
mov al, byte ptr [esi + 03BBh]
fstp dword ptr [esi + 098Ch]
cmp al, 0Fh
mov ecx, dword ptr [esi + 0998h]
mov dword ptr [esi + 0994h], ecx
jne short loc_42377e
fld dword ptr [esp + 0Ch]
mov dword ptr [esi + 098Ch], 03F800000h
fcomp qword ptr ds:[unk_858f00]
fnstsw ax
test ah, 5
jp short loc_42377e
mov byte ptr [esi + 03BBh], 0
loc_42377e:
pop edi
pop esi
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
