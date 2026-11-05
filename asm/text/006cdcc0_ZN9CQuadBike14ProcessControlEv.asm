.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z11Multiply3x3RK7CVectorRK7CMatrix:near
extern _ZN11CAutomobile14ProcessControlEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern __CIpow:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern unk_858b1c:byte
extern unk_858c20:byte
extern unk_858c24:byte
extern unk_858c84:byte
extern unk_858ca8:byte
extern unk_871abc:byte
extern unk_871ac0:byte
extern unk_871ac4:byte
extern unk_871ac8:byte
extern unk_8d3450:byte
extern unk_8d3458:byte
extern unk_8d345c:byte
extern unk_8d3460:byte
public _ZN9CQuadBike14ProcessControlEv
public loc_6cdd6f
public loc_6cddad
public loc_6cddb3
public loc_6cddc4
public loc_6cde18
public loc_6cde24
public loc_6cde28
public loc_6cde2c
public loc_6ce003
.text segment byte public use32 'CODE'
_ZN9CQuadBike14ProcessControlEv:
sub esp, 038h
push ebx
push esi
mov esi, ecx
test byte ptr [esi + 036h], 0F8h
push edi
jne near ptr loc_6ce003
mov al, byte ptr ds:[unk_8d3450]
test al, al
je near ptr loc_6ce003
mov eax, dword ptr ds:[unk_871ac0]
mov edx, dword ptr ds:[unk_8d3458]
mov ecx, dword ptr ds:[unk_871ac4]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr ds:[unk_8d345c]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr ds:[unk_8d3460]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [esi + 014h]
mov dword ptr [esp + 018h], eax
push edx
lea eax, [esi + 050h]
mov dword ptr [esp + 020h], ecx
push eax
lea ecx, [esp + 028h]
push ecx
call near ptr _Z11Multiply3x3RK7CVectorRK7CMatrix
mov ecx, dword ptr [esi + 07D4h]
mov eax, 03F800000h
add esp, 0Ch
cmp ecx, eax
jne near ptr loc_6cddc4
cmp dword ptr [esi + 07DCh], eax
jne near ptr loc_6cddc4
fld dword ptr ds:[unk_871abc]
fld dword ptr [esi + 07D8h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6cdd6f
fld dword ptr [esi + 07E0h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6cddb3
loc_6cdd6f:
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6cddb3
mov edx, dword ptr [esi + 0988h]
fld dword ptr [edx + 02Ch]
fsub dword ptr [ecx + 018h]
fabs
fmul dword ptr ds:[unk_858c84]
fld dword ptr ds:[unk_858ca8]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6cddad
fstp st(0)
fld dword ptr ds:[unk_858ca8]
loc_6cddad:
fsubr dword ptr [esp + 014h]
jmp short loc_6cde2c
loc_6cddb3:
mov eax, dword ptr ds:[unk_871ac8]
fld dword ptr ds:[unk_871abc]
mov dword ptr [esp + 010h], eax
jmp short loc_6cde2c
loc_6cddc4:
cmp dword ptr [esi + 07F8h], eax
jne short loc_6cde24
cmp dword ptr [esi + 0800h], eax
jne short loc_6cde24
mov ecx, dword ptr [esi + 014h]
fld dword ptr ds:[unk_871abc]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6cde28
mov edx, dword ptr [esi + 0988h]
fld dword ptr [edx + 030h]
fsub dword ptr [ecx + 018h]
fabs
fmul dword ptr ds:[unk_858c24]
fld dword ptr ds:[unk_858b1c]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6cde18
fstp st(0)
fld dword ptr ds:[unk_858b1c]
loc_6cde18:
fadd dword ptr ds:[unk_858c20]
fmul dword ptr [esp + 014h]
jmp short loc_6cde2c
loc_6cde24:
fld dword ptr [esp + 0Ch]
loc_6cde28:
fld dword ptr [esp + 014h]
loc_6cde2c:
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
fmul st(0), st(2)
fadd dword ptr ds:[fOne]
fdivr st(0), st(1)
fstp dword ptr [esp + 014h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
fmul dword ptr [esp + 010h]
fadd dword ptr ds:[fOne]
fdivr dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 014h]
mov edi, dword ptr [esi + 014h]
mov eax, dword ptr [esi + 090h]
mov dword ptr [esp + 0Ch], eax
fsub dword ptr [esp + 020h]
lea ebx, [esi + 0A4h]
push ebx
lea ecx, [esp + 03Ch]
fstp dword ptr [esp + 014h]
push edi
push ecx
fmul dword ptr [esp + 030h]
fsub dword ptr [esp + 030h]
fld dword ptr [edi + 020h]
fmul dword ptr ds:[fMinusOne]
fld dword ptr [edi + 024h]
fmul dword ptr ds:[fMinusOne]
fld dword ptr [edi + 028h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 040h]
fxch st(1)
fmul st(0), st(2)
fstp dword ptr [esp + 020h]
fmul st(0), st(1)
fld dword ptr [esp + 040h]
fmul st(0), st(2)
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 038h]
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 03Ch]
fstp st(0)
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 040h]
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [eax]
fadd dword ptr [edi]
mov edx, esp
fstp dword ptr [esp + 020h]
fld dword ptr [eax + 4]
fadd dword ptr [edi + 4]
fstp dword ptr [esp + 024h]
fld dword ptr [eax + 8]
fadd dword ptr [edi + 8]
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 03Ch]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
fld dword ptr [esp + 010h]
mov edi, dword ptr [esi + 014h]
fmul dword ptr [edi + 020h]
mov eax, dword ptr [esi + 090h]
fld dword ptr [esp + 010h]
push ebx
fmul dword ptr [edi + 024h]
lea ecx, [esp + 03Ch]
fld dword ptr [esp + 014h]
mov dword ptr [esp + 014h], eax
fmul dword ptr [edi + 028h]
push edi
push ecx
fstp dword ptr [esp + 040h]
fxch st(1)
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp + 028h]
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [edi + 010h]
fadd dword ptr [eax]
mov edx, esp
sub esp, 0Ch
fstp dword ptr [esp + 044h]
fld dword ptr [eax + 4]
fadd dword ptr [edi + 014h]
fstp dword ptr [esp + 048h]
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 044h]
fadd dword ptr [edi + 018h]
mov ecx, dword ptr [esp + 048h]
mov dword ptr [edx], eax
mov dword ptr [edx + 4], ecx
fstp dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 030h]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 034h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_6ce003:
mov ecx, esi
call near ptr _ZN11CAutomobile14ProcessControlEv
pop edi
pop esi
pop ebx
add esp, 038h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
