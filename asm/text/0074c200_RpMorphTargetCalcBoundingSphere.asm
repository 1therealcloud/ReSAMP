.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwBBoxCalculate:near
extern __rwSqrt:near
extern fZero:byte
extern unk_858b8c:byte
extern unk_872490:byte
public _RpMorphTargetCalcBoundingSphere
public loc_74c26f
public loc_74c2ac
public loc_74c2ae
public loc_74c2d8
.text segment byte public use32 'CODE'
_RpMorphTargetCalcBoundingSphere:
sub esp, 02Ch
push esi
push edi
mov edi, dword ptr [esp + 038h]
lea edx, [esp + 01Ch]
mov dword ptr [esp + 8], 0
mov eax, dword ptr [edi]
mov ecx, dword ptr [edi + 014h]
mov esi, dword ptr [eax + 014h]
push esi
push ecx
push edx
call near ptr _RwBBoxCalculate
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 034h]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 038h]
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 03Ch]
mov ecx, dword ptr [edi + 014h]
add esp, 0Ch
test esi, esi
fstp dword ptr [esp + 014h]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 014h]
je short loc_74c2d8
loc_74c26f:
fld dword ptr [ecx]
fsub dword ptr [esp + 0Ch]
fld dword ptr [ecx + 4]
fsub dword ptr [esp + 010h]
fld dword ptr [ecx + 8]
fsub dword ptr [esp + 014h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr [esp + 8]
fnstsw ax
and eax, 04100h
jne short loc_74c2ac
fstp dword ptr [esp + 8]
jmp short loc_74c2ae
loc_74c2ac:
fstp st(0)
loc_74c2ae:
add ecx, 0Ch
dec esi
jne short loc_74c26f
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
and eax, 04100h
jne short loc_74c2d8
mov eax, dword ptr [esp + 8]
push eax
call near ptr __rwSqrt
fstp dword ptr [esp + 0Ch]
add esp, 4
loc_74c2d8:
mov ecx, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 0Ch]
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_872490]
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
mov eax, edi
pop edi
pop esi
add esp, 02Ch
ret
db 090h,090h,090h
.text ends
end
