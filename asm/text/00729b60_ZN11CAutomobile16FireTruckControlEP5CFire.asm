.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z11Multiply3x3RK7CVectorRK7CMatrix:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z17FindPlayerVehicleib:near
extern _ZN13CWaterCannons9UpdateOneEjP7CVectorS1_:near
extern _ZN4CPad14GetCarGunFiredEv:near
extern _ZN4CPad15GetCarGunUpDownEv:near
extern _ZN4CPad18GetCarGunLeftRightEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _minusPi:byte
extern _rand:near
extern _twoPi:byte
extern fZero:byte
extern unk_858b88:byte
extern unk_858c24:byte
extern unk_858c54:byte
extern unk_858c58:byte
extern unk_858cdc:byte
extern unk_858fcc:byte
extern unk_863988:byte
extern unk_872a30:byte
extern unk_872a34:byte
extern unk_872a38:byte
extern unk_872a3c:byte
extern unk_872a40:byte
extern unk_872a44:byte
extern unk_872a48:byte
extern unk_872a4c:byte
extern unk_872a50:byte
extern unk_872a54:byte
extern unk_872a58:byte
extern unk_872a5c:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_b6f32c:byte
public _ZN11CAutomobile16FireTruckControlEP5CFire
public loc_729c18
public loc_729c1e
public loc_729c45
public loc_729c62
public loc_729c95
public loc_729cb2
public loc_729ce8
public loc_729d05
public loc_729d11
public loc_729d79
public loc_729d7f
public loc_729d85
public loc_729da6
public loc_729dbf
public loc_729dc5
public loc_729ded
public loc_729e02
public loc_729e1f
public loc_729e3e
public loc_729e69
public loc_729e88
public loc_729e8d
public loc_729e90
public loc_729ead
public loc_729ec8
public loc_729eca
public loc_729eeb
public loc_729f08
public loc_729f54
public loc_729f5e
public loc_729f82
public loc_729f96
public loc_729fae
public loc_729ff4
public loc_72a0d4
public loc_72a10c
public loc_72a11c
public loc_72a11f
public loc_72a1c4
public loc_72a1ec
public loc_72a1f2
public loc_72a268
.text segment byte public use32 'CODE'
_ZN11CAutomobile16FireTruckControlEP5CFire:
sub esp, 034h
push ebx
push esi
push edi
push 0
push -1
mov esi, ecx
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
mov ebx, 0259h
jne near ptr loc_729e3e
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
cmp word ptr [eax + unk_b6f1a8], 012h
jne near ptr loc_729d11
lea eax, [eax + unk_b6f32c]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esi + 014h]
mov dword ptr [esp + 028h], ecx
push eax
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 030h], edx
push ecx
lea edx, [esp + 03Ch]
push edx
call near ptr _Z11Multiply3x3RK7CVectorRK7CMatrix
mov ecx, dword ptr [eax]
mov dword ptr [esp + 034h], ecx
fld dword ptr [esp + 034h]
mov edx, dword ptr [eax + 4]
fchs
mov dword ptr [esp + 038h], edx
fld dword ptr [esp + 038h]
fpatan
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 03Ch], eax
add esp, 0Ch
cmp word ptr [esi + 022h], bx
fld dword ptr [esp + 030h]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
faddp st(1), st(0)
fsqrt
fxch st(1)
fxch st(1)
fpatan
jne short loc_729c18
fld dword ptr ds:[unk_872a44]
jmp short loc_729c1e
loc_729c18:
fld dword ptr ds:[unk_872a38]
loc_729c1e:
fadd st(0), st(1)
fstp dword ptr [esp + 0Ch]
fstp st(0)
fld dword ptr [esi + 094Ch]
fadd dword ptr ds:[_Pi]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_729c45
fsub dword ptr ds:[_twoPi]
jmp short loc_729c62
loc_729c45:
fld dword ptr [esi + 094Ch]
fsub dword ptr ds:[_Pi]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_729c62
fadd dword ptr ds:[_twoPi]
loc_729c62:
fld st(0)
fsub dword ptr [esi + 094Ch]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_872a48]
fstp dword ptr [esp + 044h]
fcom dword ptr [esp + 044h]
fnstsw ax
test ah, 041h
jne short loc_729c95
fstp st(0)
fstp st(0)
fld dword ptr [esp + 044h]
fadd dword ptr [esi + 094Ch]
jmp short loc_729cb2
loc_729c95:
fld dword ptr [esp + 044h]
fchs
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_729cb2
fstp st(0)
fld dword ptr [esi + 094Ch]
fsub dword ptr [esp + 044h]
loc_729cb2:
fstp dword ptr [esi + 094Ch]
fld dword ptr [esp + 0Ch]
fsub dword ptr [esi + 0950h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_872a4c]
fstp dword ptr [esp + 044h]
fcom dword ptr [esp + 044h]
fnstsw ax
test ah, 041h
jne short loc_729ce8
fstp st(0)
fld dword ptr [esp + 044h]
jmp near ptr loc_729d79
loc_729ce8:
fld dword ptr [esp + 044h]
fchs
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_729d05
fld dword ptr [esi + 0950h]
fsub dword ptr [esp + 044h]
jmp short loc_729d7f
loc_729d05:
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 0950h], ecx
jmp short loc_729d85
loc_729d11:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad18GetCarGunLeftRightEv
movsx edx, ax
mov dword ptr [esp + 044h], edx
push 0
fild dword ptr [esp + 048h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_872a48]
fmul dword ptr ds:[unk_858b88]
fsubr dword ptr [esi + 094Ch]
fstp dword ptr [esi + 094Ch]
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx eax, ax
mov dword ptr [esp + 044h], eax
fild dword ptr [esp + 044h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_872a4c]
fmul dword ptr ds:[unk_858b88]
loc_729d79:
fadd dword ptr [esi + 0950h]
loc_729d7f:
fstp dword ptr [esi + 0950h]
loc_729d85:
fld dword ptr [esi + 094Ch]
fcomp dword ptr ds:[_minusPi]
fld dword ptr [esi + 094Ch]
fnstsw ax
test ah, 5
jp short loc_729da6
fadd dword ptr ds:[_twoPi]
jmp short loc_729dbf
loc_729da6:
fcomp dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_729dc5
fld dword ptr [esi + 094Ch]
fsub dword ptr ds:[_twoPi]
loc_729dbf:
fstp dword ptr [esi + 094Ch]
loc_729dc5:
cmp word ptr [esi + 022h], bx
fld dword ptr ds:[unk_872a34]
mov ecx, dword ptr ds:[unk_872a30]
mov dword ptr [esp + 044h], ecx
jne short loc_729ded
mov edx, dword ptr ds:[unk_872a3c]
fstp st(0)
fld dword ptr ds:[unk_872a40]
mov dword ptr [esp + 044h], edx
loc_729ded:
fcom dword ptr [esi + 0950h]
fnstsw ax
test ah, 041h
jne short loc_729e02
fstp dword ptr [esi + 0950h]
jmp short loc_729e1f
loc_729e02:
fstp st(0)
fld dword ptr [esi + 0950h]
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 041h
jne short loc_729e1f
mov eax, dword ptr [esp + 044h]
mov dword ptr [esi + 0950h], eax
loc_729e1f:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad14GetCarGunFiredEv
test ax, ax
je near ptr loc_72a268
jmp near ptr loc_729f96
loc_729e3e:
mov cl, byte ptr [esi + 036h]
and cl, 0F8h
cmp cl, 018h
jne near ptr loc_72a268
mov edi, dword ptr [esp + 044h]
test edi, edi
je near ptr loc_72a268
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_729e88
lea edx, [esi + 4]
lea ecx, [esi + 4]
loc_729e69:
test eax, eax
fld dword ptr [edi + 4]
fsub dword ptr [ecx]
fchs
fld dword ptr [edi + 8]
fsub dword ptr [edx + 4]
fpatan
je short loc_729e8d
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
jmp short loc_729e90
loc_729e88:
lea ecx, [eax + 030h]
jmp short loc_729e69
loc_729e8d:
fld dword ptr [esi + 010h]
loc_729e90:
fld dword ptr ds:[_Pi]
fadd st(0), st(1)
fld st(2)
fcompp
fnstsw ax
test ah, 041h
jne short loc_729ead
fxch st(1)
fsub dword ptr ds:[_twoPi]
jmp short loc_729ec8
loc_729ead:
fld dword ptr ds:[_Pi]
fsubr st(0), st(1)
fld st(2)
fcompp
fnstsw ax
test ah, 5
jp short loc_729eca
fxch st(1)
fadd dword ptr ds:[_twoPi]
loc_729ec8:
fxch st(1)
loc_729eca:
fsubp st(1), st(0)
fld dword ptr [esi + 094Ch]
fadd dword ptr ds:[_Pi]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_729eeb
fsub dword ptr ds:[_twoPi]
jmp short loc_729f08
loc_729eeb:
fld dword ptr [esi + 094Ch]
fsub dword ptr ds:[_Pi]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_729f08
fadd dword ptr ds:[_twoPi]
loc_729f08:
fld st(0)
fsub dword ptr [esi + 094Ch]
fstp dword ptr [esp + 0Ch]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858c58]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 0Ch]
fabs
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 5
jnp short loc_729f5e
fstp st(0)
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_729f54
fld dword ptr [esp + 044h]
fadd dword ptr [esi + 094Ch]
jmp short loc_729f5e
loc_729f54:
fld dword ptr [esi + 094Ch]
fsub dword ptr [esp + 044h]
loc_729f5e:
fstp dword ptr [esi + 094Ch]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and edx, 0FFFh
test edx, edx
mov dword ptr [esp + 044h], edx
fild dword ptr [esp + 044h]
jge short loc_729f82
fadd dword ptr ds:[unk_858c54]
loc_729f82:
fmul dword ptr ds:[unk_863988]
fsin
fmul dword ptr ds:[unk_858fcc]
fstp dword ptr [esi + 0950h]
loc_729f96:
mov eax, dword ptr [esi + 0698h]
test eax, eax
je short loc_729fae
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
add esp, 4
add eax, 030h
jmp short loc_729ff4
loc_729fae:
mov dword ptr [esp + 034h], 0
mov ecx, dword ptr [esp + 034h]
mov dword ptr [esp + 03Ch], 03FE66666h
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 038h], 03FC00000h
mov edx, dword ptr [esp + 038h]
lea ecx, [esp + 028h]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esi + 014h]
push ecx
mov dword ptr [esp + 030h], edx
push eax
lea edx, [esp + 03Ch]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
add esp, 0Ch
loc_729ff4:
fld dword ptr [esi + 0950h]
mov edx, dword ptr [eax + 4]
fcos
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 014h], edx
fld dword ptr [esi + 094Ch]
fsin
fmul st(0), st(1)
fchs
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
fld dword ptr [esi + 094Ch]
mov dword ptr [esp + 028h], ecx
fcos
lea ecx, [esp + 028h]
push ecx
fmul st(0), st(1)
fstp dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [esp + 030h], edx
fstp st(0)
lea edx, [esp + 038h]
fld dword ptr [esi + 0950h]
fsin
fstp dword ptr [esp + 040h]
mov eax, dword ptr [esp + 040h]
mov dword ptr [esp + 034h], eax
mov eax, dword ptr [esi + 014h]
push eax
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esi + 0698h]
add esp, 0Ch
test eax, eax
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 020h], edx
je near ptr loc_72a1c4
cmp word ptr [esi + 022h], bx
fld dword ptr [esp + 01Ch]
jne short loc_72a0d4
fmul dword ptr ds:[unk_872a54]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_872a54]
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_872a54]
fstp dword ptr [esp + 03Ch]
fxch st(1)
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd st(0), st(1)
fstp dword ptr [esp + 014h]
fstp st(0)
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 03Ch]
jmp short loc_72a10c
loc_72a0d4:
fmul dword ptr ds:[unk_872a50]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_872a50]
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_872a50]
fstp dword ptr [esp + 03Ch]
fxch st(1)
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 03Ch]
fadd dword ptr [esp + 018h]
loc_72a10c:
mov eax, dword ptr [esi + 014h]
fstp dword ptr [esp + 018h]
test eax, eax
je short loc_72a11c
add eax, 030h
jmp short loc_72a11f
loc_72a11c:
lea eax, [esi + 4]
loc_72a11f:
fld dword ptr [esp + 010h]
sub esp, 0Ch
fsub dword ptr [eax]
mov edi, esp
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 044h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 040h]
mov dword ptr [edi], eax
mov dword ptr [edi + 4], ecx
mov dword ptr [esp + 038h], ecx
lea ecx, [esp + 040h]
fstp dword ptr [esp + 048h]
mov edx, dword ptr [esp + 048h]
push ecx
mov ecx, esi
mov dword ptr [esp + 038h], eax
mov dword ptr [esp + 040h], edx
mov dword ptr [edi + 8], edx
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov edx, dword ptr [eax]
mov dword ptr [esp + 028h], edx
fld dword ptr [esp + 028h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 02Ch], ecx
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 030h], edx
fld dword ptr [esp + 030h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 03Ch]
fxch st(1)
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 03Ch]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
loc_72a1c4:
call near ptr _rand
and eax, 0Fh
cmp word ptr [esi + 022h], bx
mov dword ptr [esp + 044h], eax
fild dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858cdc]
fadd dword ptr [esp + 024h]
jne short loc_72a1ec
fld dword ptr ds:[unk_872a5c]
jmp short loc_72a1f2
loc_72a1ec:
fld dword ptr ds:[unk_872a58]
loc_72a1f2:
fld dword ptr [esp + 01Ch]
lea eax, [esi + 044h]
mov ecx, dword ptr [eax]
fmul st(0), st(1)
fld dword ptr [esp + 020h]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
fmul st(0), st(2)
mov dword ptr [esp + 03Ch], eax
mov dword ptr [esp + 034h], ecx
fstp dword ptr [esp + 020h]
mov dword ptr [esp + 038h], edx
fxch st(1)
lea ecx, [esp + 01Ch]
fmul st(0), st(2)
push ecx
lea edx, [esp + 014h]
push edx
fstp dword ptr [esp + 02Ch]
push esi
fld dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 040h]
fadd st(0), st(1)
fstp dword ptr [esp + 028h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 048h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 030h]
call near ptr _ZN13CWaterCannons9UpdateOneEjP7CVectorS1_
add esp, 0Ch
loc_72a268:
pop edi
pop esi
pop ebx
add esp, 034h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
