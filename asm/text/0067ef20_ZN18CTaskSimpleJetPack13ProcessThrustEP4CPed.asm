.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CCamera21CalculateGroundHeightEj:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern __CIpow:near
extern fMaxJetpackHeight:byte
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern gravity:byte
extern sub_4e0ee0:near
extern sub_4e28a0:near
extern unk_858b8c:byte
extern unk_858f34:byte
extern unk_8703dc:byte
extern unk_8d2f38:byte
extern unk_8d2f3c:byte
extern unk_8d2f40:byte
extern unk_8d2f44:byte
extern unk_8d2f4c:byte
extern unk_8d2f58:byte
extern unk_8d2f5c:byte
extern unk_8d2f60:byte
extern unk_8d2f64:byte
public _ZN18CTaskSimpleJetPack13ProcessThrustEP4CPed
public loc_67f023
public loc_67f067
public loc_67f103
public loc_67f116
public loc_67f23c
public loc_67f24e
public loc_67f277
public loc_67f2b1
public loc_67f2b5
public loc_67f36f
public loc_67f436
public loc_67f43d
public loc_67f4d5
public loc_67f4dd
public loc_67f528
public loc_67f542
public loc_67f544
public loc_67f575
public loc_67f57d
public loc_67f5c8
public loc_67f5e2
public loc_67f5e4
public loc_67f68d
.text segment byte public use32 'CODE'
_ZN18CTaskSimpleJetPack13ProcessThrustEP4CPed:
sub esp, 030h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 044h]
lea esi, [edi + 044h]
mov ebx, ecx
mov eax, esi
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], eax
mov al, byte ptr [ebx + 0Dh]
test al, al
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 02Ch], edx
je near ptr loc_67f103
mov eax, dword ptr [edi + 014h]
fld dword ptr [eax + 020h]
mov ecx, dword ptr [edi + 08Ch]
fmul dword ptr ds:[gravity]
add eax, 020h
fld dword ptr [eax + 4]
mov dword ptr [esp + 044h], ecx
fmul dword ptr ds:[gravity]
sub esp, 0Ch
fld dword ptr [eax + 8]
mov edx, esp
fmul dword ptr ds:[gravity]
fstp dword ptr [esp + 048h]
fxch st(1)
fmul dword ptr [esp + 050h]
fstp dword ptr [esp + 028h]
fmul dword ptr [esp + 050h]
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 050h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 01Ch]
fxch st(1)
mov dword ptr [edx], eax
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [edx + 4], ecx
mov ecx, edi
fstp dword ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
fld dword ptr [esi + 8]
fld dword ptr [esi + 4]
fld dword ptr [esi]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 044h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8d2f44]
fmul dword ptr ds:[gravity]
fld st(0)
fmul st(0), st(1)
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 041h
jne short loc_67f023
fmul dword ptr ds:[unk_858f34]
loc_67f023:
fld st(0)
fmul st(0), st(1)
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 041h
jne short loc_67f067
mov dword ptr [esp + 010h], 0
fstp st(0)
mov edx, dword ptr [esp + 010h]
mov ecx, esi
mov dword ptr [ecx], edx
mov dword ptr [esp + 014h], 0
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
jmp near ptr loc_67f43d
loc_67f067:
fld dword ptr [esi]
sub esp, 0Ch
fmul dword ptr ds:[fMinusOne]
mov eax, esp
fld dword ptr [esi + 4]
fmul dword ptr ds:[fMinusOne]
fld dword ptr [esi + 8]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 050h]
fsqrt
fdivr dword ptr ds:[fOne]
fst dword ptr [esp + 050h]
fmul st(0), st(2)
fstp dword ptr [esp + 028h]
fmul dword ptr [esp + 050h]
fstp st(1)
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 050h]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 028h]
fmul st(0), st(2)
fstp dword ptr [esp + 040h]
fmul st(0), st(1)
fstp dword ptr [esp + 044h]
fmul dword ptr [esp + 030h]
fld dword ptr [edi + 08Ch]
fld dword ptr [esp + 040h]
fmul st(0), st(1)
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 01Ch]
fld dword ptr [esp + 044h]
mov dword ptr [eax], ecx
fmul st(0), st(1)
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
fxch st(1)
fmul st(0), st(1)
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
fstp st(0)
mov dword ptr [eax + 8], ecx
jmp near ptr loc_67f436
loc_67f103:
mov al, byte ptr [ebx + 0Eh]
fld dword ptr ds:[unk_8d2f38]
test al, al
jge short loc_67f116
fmul dword ptr ds:[unk_858b8c]
loc_67f116:
mov eax, dword ptr [edi + 014h]
fld dword ptr [eax + 020h]
add eax, 020h
fmul dword ptr ds:[gravity]
mov edx, dword ptr [edi + 08Ch]
fld dword ptr [eax + 4]
mov dword ptr [esp + 044h], edx
fmul dword ptr ds:[gravity]
sub esp, 0Ch
fld dword ptr [eax + 8]
mov eax, esp
fmul dword ptr ds:[gravity]
fstp dword ptr [esp + 030h]
fxch st(1)
fmul st(0), st(2)
fstp dword ptr [esp + 040h]
fmul st(0), st(1)
fld dword ptr [esp + 030h]
fmul st(0), st(2)
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 050h]
fstp dword ptr [esp + 028h]
fmul dword ptr [esp + 050h]
fstp st(1)
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 050h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 01Ch]
fxch st(1)
mov dword ptr [eax], ecx
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 8], ecx
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
mov al, byte ptr [ebx + 0Eh]
test al, al
jle near ptr loc_67f36f
fld dword ptr [ebx + 014h]
mov ecx, dword ptr [edi + 014h]
fcos
fld st(0)
fmul dword ptr [ecx + 020h]
fld st(1)
fmul dword ptr [ecx + 024h]
fstp dword ptr [esp + 038h]
fxch st(1)
fmul dword ptr [ecx + 028h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [ebx + 014h]
fsin
fchs
fld st(0)
fmul dword ptr [ecx + 010h]
fstp dword ptr [esp + 01Ch]
fld st(0)
fmul dword ptr [ecx + 014h]
fstp dword ptr [esp + 020h]
fmul dword ptr [ecx + 018h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 01Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 03Ch]
fst dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_8703dc]
fnstsw ax
test ah, 041h
jne short loc_67f23c
mov edx, dword ptr ds:[unk_8703dc]
mov dword ptr [esp + 018h], edx
loc_67f23c:
test ecx, ecx
mov dword ptr [esp + 044h], 03F800000h
lea ebp, [ecx + 030h]
jne short loc_67f24e
lea ebp, [edi + 4]
loc_67f24e:
push 2
mov ecx, offset TheCamera
call near ptr _ZN7CCamera21CalculateGroundHeightEj
fadd dword ptr ds:[fMaxJetpackHeight]
fcomp dword ptr [ebp + 8]
fnstsw ax
test ah, 5
jp short loc_67f2b1
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ebp, [eax + 030h]
jne short loc_67f277
lea ebp, [edi + 4]
loc_67f277:
push 2
mov ecx, offset TheCamera
call near ptr _ZN7CCamera21CalculateGroundHeightEj
fadd dword ptr ds:[fMaxJetpackHeight]
fsubr dword ptr [ebp + 8]
fmul dword ptr ds:[g_blendDistInv_]
fsubr dword ptr ds:[fOne]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_67f2b5
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_67f2b5
loc_67f2b1:
fld dword ptr [esp + 044h]
loc_67f2b5:
fld dword ptr [esp + 010h]
sub esp, 0Ch
fmul dword ptr ds:[gravity]
mov eax, esp
fld dword ptr [esp + 020h]
fmul dword ptr ds:[gravity]
fld dword ptr [esp + 024h]
fmul dword ptr ds:[gravity]
fstp dword ptr [esp + 030h]
fxch st(1)
fmul st(0), st(2)
fstp dword ptr [esp + 040h]
fmul st(0), st(1)
fld dword ptr [esp + 030h]
fmul st(0), st(2)
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 040h]
fmul dword ptr ds:[unk_8d2f3c]
fstp dword ptr [esp + 028h]
fmul dword ptr ds:[unk_8d2f3c]
fstp st(1)
fld dword ptr [esp + 048h]
fmul dword ptr ds:[unk_8d2f3c]
fld dword ptr [edi + 08Ch]
fld dword ptr [esp + 028h]
fmul st(0), st(1)
fstp dword ptr [esp + 040h]
fxch st(2)
fmul st(0), st(2)
fstp dword ptr [esp + 044h]
fmul st(0), st(1)
fxch st(1)
fstp st(0)
fld dword ptr [esp + 040h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
fld dword ptr [esp + 044h]
mov dword ptr [eax], ecx
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + 8], ecx
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
loc_67f36f:
fld dword ptr [ebx + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_67f43d
mov eax, dword ptr [edi + 014h]
fld dword ptr [ebx + 010h]
fld st(0)
sub esp, 0Ch
fmul dword ptr [eax]
mov edx, esp
fld st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 044h]
fxch st(1)
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 048h]
fmul dword ptr ds:[gravity]
fld dword ptr [esp + 044h]
fmul dword ptr ds:[gravity]
fld dword ptr [esp + 048h]
fmul dword ptr ds:[gravity]
fstp dword ptr [esp + 048h]
fxch st(1)
fmul dword ptr ds:[unk_8d2f40]
fstp dword ptr [esp + 028h]
fmul dword ptr ds:[unk_8d2f40]
fld dword ptr [esp + 048h]
fmul dword ptr ds:[unk_8d2f40]
fld dword ptr [edi + 08Ch]
fld dword ptr [esp + 028h]
fmul st(0), st(1)
fstp dword ptr [esp + 040h]
fxch st(2)
fmul st(0), st(2)
fstp dword ptr [esp + 044h]
fmul st(0), st(1)
fxch st(1)
fstp st(0)
fld dword ptr [esp + 040h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
fld dword ptr [esp + 044h]
mov dword ptr [edx], eax
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [edx + 4], ecx
fstp dword ptr [esp + 030h]
mov eax, dword ptr [esp + 030h]
mov dword ptr [edx + 8], eax
loc_67f436:
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
loc_67f43d:
fld dword ptr [esi]
fsub dword ptr [esp + 028h]
fld dword ptr [esi + 4]
fsub dword ptr [esp + 02Ch]
fld dword ptr [esi + 8]
fsub dword ptr [esp + 030h]
fstp dword ptr [esp + 030h]
fld dword ptr [esi]
fsub dword ptr [ebx + 030h]
fld dword ptr [esi + 4]
fsub dword ptr [ebx + 034h]
fstp dword ptr [esp + 038h]
fld dword ptr [esi + 8]
fsub dword ptr [ebx + 038h]
fstp dword ptr [esp + 03Ch]
fadd st(0), st(2)
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 038h]
fadd st(0), st(1)
fstp dword ptr [esp + 014h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 03Ch]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 018h]
fld dword ptr ds:[unk_8d2f64]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld dword ptr [esp + 018h]
mov eax, dword ptr [edi + 014h]
fmul dword ptr [eax + 018h]
add eax, 010h
fld dword ptr [esp + 014h]
mov cl, 1
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [eax]
mov al, byte ptr [edi + 046Ch]
db 084h,0C1h ; test cl, al
faddp st(1), st(0)
jne short loc_67f4d5
mov edx, dword ptr [edi + 046Ch]
shr edx, 1
db 084h,0D1h ; test cl, dl
je short loc_67f4dd
loc_67f4d5:
fstp st(0)
fld dword ptr ds:[fZero]
loc_67f4dd:
fmul dword ptr ds:[unk_8d2f5c]
fsubr dword ptr [ebx + 024h]
fst dword ptr [ebx + 024h]
fld dword ptr [ebx + 018h]
fsin
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8d2f60]
fsubp st(1), st(0)
fmul st(0), st(1)
fst dword ptr [ebx + 024h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fadd dword ptr [ebx + 018h]
fst dword ptr [esp + 044h]
fst dword ptr [ebx + 018h]
fcomp dword ptr ds:[unk_8d2f58]
fnstsw ax
test ah, 041h
jne short loc_67f528
mov eax, dword ptr ds:[unk_8d2f58]
mov dword ptr [ebx + 018h], eax
jmp short loc_67f544
loc_67f528:
fld dword ptr ds:[unk_8d2f58]
fchs
fld dword ptr [esp + 044h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_67f542
fstp dword ptr [ebx + 018h]
jmp short loc_67f544
loc_67f542:
fstp st(0)
loc_67f544:
mov eax, dword ptr [edi + 014h]
fld dword ptr [esp + 018h]
fmul dword ptr [eax + 8]
fld dword ptr [esp + 014h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [eax]
mov al, byte ptr [edi + 046Ch]
db 084h,0C1h ; test cl, al
faddp st(1), st(0)
jne short loc_67f575
mov edx, dword ptr [edi + 046Ch]
shr edx, 1
db 084h,0D1h ; test cl, dl
je short loc_67f57d
loc_67f575:
fstp st(0)
fld dword ptr ds:[fZero]
loc_67f57d:
fmul dword ptr ds:[unk_8d2f5c]
fsubr dword ptr [ebx + 028h]
fst dword ptr [ebx + 028h]
fld dword ptr [ebx + 01Ch]
fsin
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8d2f60]
fsubp st(1), st(0)
fmul st(0), st(1)
fst dword ptr [ebx + 028h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fadd dword ptr [ebx + 01Ch]
fst dword ptr [esp + 044h]
fst dword ptr [ebx + 01Ch]
fcomp dword ptr ds:[unk_8d2f58]
fnstsw ax
test ah, 041h
jne short loc_67f5c8
mov eax, dword ptr ds:[unk_8d2f58]
mov dword ptr [ebx + 01Ch], eax
jmp short loc_67f5e4
loc_67f5c8:
fld dword ptr ds:[unk_8d2f58]
fchs
fld dword ptr [esp + 044h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_67f5e2
fstp dword ptr [ebx + 01Ch]
jmp short loc_67f5e4
loc_67f5e2:
fstp st(0)
loc_67f5e4:
fmul dword ptr [ebx + 020h]
fstp dword ptr [ebx + 020h]
fld dword ptr [esi + 8]
fld dword ptr [esi + 4]
fld dword ptr [esi]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 044h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 044h]
fmul dword ptr ds:[unk_8d2f4c]
fsubr dword ptr ds:[fOne]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld st(0)
fmul dword ptr [esi]
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
fld st(0)
fmul dword ptr [esi + 4]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
fmul dword ptr [esi + 8]
mov dword ptr [esi], eax
mov dword ptr [esi + 4], ecx
fstp dword ptr [esp + 030h]
mov edx, dword ptr [esp + 030h]
mov dword ptr [esi + 8], edx
mov dword ptr [ebx + 030h], eax
mov al, byte ptr [ebx + 8]
test al, al
mov dword ptr [ebx + 034h], ecx
mov dword ptr [ebx + 038h], edx
jne short loc_67f68d
lea esi, [edi + 0138h]
mov ecx, esi
call near ptr sub_4e28a0
movsx edx, byte ptr [ebx + 0Eh]
mov ecx, dword ptr [ebx + 014h]
mov dword ptr [esp + 044h], edx
push ecx
push ecx
fild dword ptr [esp + 04Ch]
mov ecx, esi
fstp dword ptr [esp]
call near ptr sub_4e0ee0
loc_67f68d:
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
