.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z11Multiply3x3RK7CVectorRK7CMatrix:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern __CIpow:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern unk_858b8c:byte
extern unk_858cdc:byte
extern unk_859060:byte
extern unk_871ddc:byte
public sub_6d2740
public loc_6d2777
public loc_6d27b5
public loc_6d2928
.text segment byte public use32 'CODE'
sub_6d2740:
fld dword ptr [esp + 8]
sub esp, 028h
push ebx
push ebp
push esi
mov esi, ecx
cmp word ptr [esi + 022h], 01CCh
mov eax, dword ptr [esi + 0384h]
fmul dword ptr [eax + 0ACh]
push edi
fmul dword ptr [esp + 040h]
fmul dword ptr [esi + 08Ch]
fmul dword ptr ds:[unk_858cdc]
jne short loc_6d2777
fmul dword ptr ds:[unk_871ddc]
loc_6d2777:
mov ebp, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [ebp + 018h]
lea edi, [esi + 044h]
fld dword ptr [edi + 4]
fmul dword ptr [ebp + 014h]
faddp st(1), st(0)
fld dword ptr [edi]
fmul dword ptr [ebp + 010h]
faddp st(1), st(0)
fld st(0)
fmul st(0), st(1)
fadd dword ptr ds:[g_blendDistInv_]
fmulp st(2), st(0)
fstp st(0)
fadd dword ptr ds:[fOne]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6d27b5
fchs
loc_6d27b5:
fld dword ptr ds:[fOne]
mov ebx, dword ptr [esp + 03Ch]
fdiv st(0), st(1)
fstp dword ptr [esp + 040h]
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 040h]
fmul dword ptr [ebx + 024h]
fld dword ptr [esp + 010h]
call near ptr __CIpow
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 040h]
fmul dword ptr [ebx + 028h]
fld dword ptr [esp + 010h]
call near ptr __CIpow
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 040h]
fmul dword ptr [ebx + 02Ch]
fld dword ptr [esp + 010h]
call near ptr __CIpow
push ebp
lea ecx, [esp + 030h]
push edi
fstp dword ptr [esp + 024h]
push ecx
call near ptr _Z11Multiply3x3RK7CVectorRK7CMatrix
fld dword ptr [esp + 020h]
mov ecx, dword ptr [eax]
mov edx, edi
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
fmul dword ptr [edi]
mov eax, dword ptr [esi + 014h]
push edi
fstp dword ptr [edi]
push eax
fld dword ptr [esp + 02Ch]
lea ecx, [esp + 040h]
fmul dword ptr [esi + 048h]
push ecx
fst dword ptr [esi + 048h]
fld dword ptr [esp + 034h]
fmul dword ptr [esi + 04Ch]
fstp dword ptr [esi + 04Ch]
fld dword ptr [esp + 030h]
fsub dword ptr ds:[fOne]
fmul st(0), st(1)
fstp dword ptr [esp + 058h]
fstp st(0)
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov dword ptr [edi], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edi + 4], ecx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [esi + 014h]
mov dword ptr [edi + 8], edx
fld dword ptr [eax + 020h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 038h]
fld dword ptr [eax + 024h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 03Ch]
fld dword ptr [eax + 028h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 058h]
fmul dword ptr [esi + 08Ch]
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 03Ch]
add esp, 0Ch
fld st(0)
fmul dword ptr [eax + 010h]
fstp dword ptr [esp + 038h]
fld st(0)
fmul dword ptr [eax + 014h]
fstp dword ptr [esp + 03Ch]
fmul dword ptr [eax + 018h]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 03Ch]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
fstp dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
fld dword ptr [esi + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6d2928
fld dword ptr [esp + 01Ch]
fmul dword ptr [esi + 04Ch]
fstp dword ptr [esi + 04Ch]
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret 8
loc_6d2928:
fld dword ptr ds:[fOne]
pop edi
fsub dword ptr [esp + 018h]
fmul qword ptr ds:[unk_859060]
fadd dword ptr [esp + 018h]
fmul dword ptr [esi + 04Ch]
fstp dword ptr [esi + 04Ch]
pop esi
pop ebp
pop ebx
add esp, 028h
ret 8
db 090h,090h,090h,090h
.text ends
end
