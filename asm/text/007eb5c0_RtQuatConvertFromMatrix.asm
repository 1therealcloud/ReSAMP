.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _QuatFromXDiagDomMatrix:near
extern _QuatFromYDiagDomMatrix:near
extern _QuatFromZDiagDomMatrix:near
extern __rwSqrt:near
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
public _RtQuatConvertFromMatrix
public loc_7eb63a
public loc_7eb640
public loc_7eb670
public loc_7eb684
public loc_7eb689
.text segment byte public use32 'CODE'
_RtQuatConvertFromMatrix:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
test edi, edi
je short loc_7eb63a
mov esi, dword ptr [esp + 014h]
test esi, esi
je short loc_7eb63a
fld dword ptr [esi + 028h]
fadd dword ptr [esi]
mov ebx, 1
fadd dword ptr [esi + 014h]
fcom dword ptr ds:[fZero]
fnstsw ax
and eax, 04100h
jne short loc_7eb640
fadd dword ptr ds:[fOne]
push ecx
fstp dword ptr [esp]
call near ptr __rwSqrt
fld dword ptr ds:[unk_858b8c]
fmul st(0), st(1)
add esp, 4
mov eax, ebx
fstp dword ptr [edi + 0Ch]
fdivr dword ptr ds:[unk_858b8c]
fld dword ptr [esi + 018h]
fsub dword ptr [esi + 024h]
fmul st(0), st(1)
fstp dword ptr [edi]
fld dword ptr [esi + 020h]
fsub dword ptr [esi + 8]
fmul st(0), st(1)
fstp dword ptr [edi + 4]
fld dword ptr [esi + 4]
fsub dword ptr [esi + 010h]
fmul st(0), st(1)
fstp dword ptr [edi + 8]
pop edi
pop esi
fstp st(0)
pop ebx
ret
loc_7eb63a:
pop edi
pop esi
xor eax, eax
pop ebx
ret
loc_7eb640:
fstp st(0)
fld dword ptr [esi]
fcomp dword ptr [esi + 014h]
fnstsw ax
and eax, 04100h
jne short loc_7eb670
fld dword ptr [esi]
fcomp dword ptr [esi + 028h]
fnstsw ax
and eax, 04100h
jne short loc_7eb684
push esi
mov eax, offset _QuatFromXDiagDomMatrix
push edi
call eax
add esp, 8
mov eax, ebx
pop edi
pop esi
pop ebx
ret
loc_7eb670:
fld dword ptr [esi + 014h]
fcomp dword ptr [esi + 028h]
fnstsw ax
and eax, 04100h
mov eax, offset _QuatFromYDiagDomMatrix
je short loc_7eb689
loc_7eb684:
mov eax, offset _QuatFromZDiagDomMatrix
loc_7eb689:
push esi
push edi
call eax
add esp, 8
mov eax, ebx
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
