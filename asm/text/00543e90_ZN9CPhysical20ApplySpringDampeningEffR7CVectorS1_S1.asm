.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DAMPING_LIMIT_IN_FRAME:byte
extern DAMPING_LIMIT_OF_SPRING_FORCE:byte
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN9CPhysical10ApplyForceE7CVectorS0_b:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern fOne:byte
extern fZero:byte
extern unk_858b3c:byte
public _ZN9CPhysical20ApplySpringDampeningEffR7CVectorS1_S1_
public loc_543f12
public loc_543f18
public loc_543f27
public loc_543f3e
public loc_543f5b
public loc_543fa4
public loc_543fac
public loc_544051
public loc_5440ab
public loc_5440ee
.text segment byte public use32 'CODE'
_ZN9CPhysical20ApplySpringDampeningEffR7CVectorS1_S1_:
sub esp, 028h
mov eax, dword ptr [esp + 03Ch]
fld dword ptr [eax + 4]
push ebx
mov ebx, dword ptr [esp + 03Ch]
push esi
mov esi, dword ptr [esp + 03Ch]
fmul dword ptr [esi + 4]
push edi
fld dword ptr [eax + 8]
mov edi, ecx
fmul dword ptr [esi + 8]
sub esp, 0Ch
mov ecx, esp
faddp st(1), st(0)
fld dword ptr [esi]
fmul dword ptr [eax]
mov eax, ebx
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
faddp st(1), st(0)
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
lea ecx, [esp + 01Ch]
push ecx
fstp dword ptr [esp + 01Ch]
mov ecx, edi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
fld dword ptr [eax + 4]
fmul dword ptr [esi + 4]
fld dword ptr [eax + 8]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fld dword ptr [esi]
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esp + 048h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 5
jp short loc_543f12
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
jmp short loc_543f18
loc_543f12:
fld dword ptr ds:[unk_858b3c]
loc_543f18:
mov al, byte ptr [edi + 040h]
fmul dword ptr [esp + 038h]
test al, 1
je short loc_543f27
fld st(0)
faddp st(1), st(0)
loc_543f27:
fcom dword ptr ds:[DAMPING_LIMIT_IN_FRAME]
fnstsw ax
test ah, 041h
jne short loc_543f3e
fstp st(0)
fld dword ptr ds:[DAMPING_LIMIT_IN_FRAME]
jmp short loc_543f5b
loc_543f3e:
fld dword ptr ds:[DAMPING_LIMIT_IN_FRAME]
fchs
fstp dword ptr [esp + 040h]
fcom dword ptr [esp + 040h]
fnstsw ax
test ah, 5
jp short loc_543f5b
fstp st(0)
fld dword ptr [esp + 040h]
loc_543f5b:
fmul dword ptr [esp + 0Ch]
fchs
fst dword ptr [esp + 040h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_5440ab
fld dword ptr [esp + 040h]
fadd dword ptr [esp + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_5440ab
fld dword ptr [esp + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp near ptr loc_5440ee
loc_543fa4:
mov dword ptr [esp + 040h], 0
loc_543fac:
mov eax, dword ptr [edi + 014h]
lea edx, [edi + 0A4h]
push edx
push eax
lea ecx, [esp + 024h]
push ecx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [ebx]
fsub dword ptr [esp + 028h]
push esi
lea edx, [esp + 020h]
push edx
fstp dword ptr [esp + 024h]
lea eax, [esp + 03Ch]
fld dword ptr [ebx + 4]
push eax
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [ebx + 8]
fsub dword ptr [esp + 03Ch]
fstp dword ptr [esp + 030h]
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
fmul dword ptr [esp + 040h]
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 03Ch]
fabs
fmul dword ptr ds:[DAMPING_LIMIT_OF_SPRING_FORCE]
fstp dword ptr [esp + 040h]
fcom dword ptr [esp + 040h]
fnstsw ax
test ah, 041h
jne short loc_544051
fstp st(0)
fld dword ptr [esp + 040h]
loc_544051:
mov edx, dword ptr [ebx]
fld st(0)
fmul dword ptr [esi]
mov eax, dword ptr [ebx + 4]
push 1
sub esp, 0Ch
fstp dword ptr [esp + 020h]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [ebx + 8]
fld st(0)
fmul dword ptr [esi + 4]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 020h]
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
fmul dword ptr [esi + 8]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, edi
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
pop edi
pop esi
mov al, 1
pop ebx
add esp, 028h
ret 014h
loc_5440ab:
fld dword ptr [esp + 040h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_543fac
fld dword ptr [esp + 040h]
fadd dword ptr [esp + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_543fac
fld dword ptr [esp + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_543fa4
loc_5440ee:
fld dword ptr [esp + 048h]
fchs
fstp dword ptr [esp + 040h]
jmp near ptr loc_543fac
db 090h,090h,090h
.text ends
end
