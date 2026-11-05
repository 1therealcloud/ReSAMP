.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MatrixInvertGeneric:near
extern _MatrixQueryRotateDegenerateUnitAxis:near
extern _Z11RwV3dLengthPK5RwV3d:near
extern fOne:byte
extern fZero:byte
extern unk_858c58:byte
extern unk_884634:byte
public _RwMatrixQueryRotate
public loc_7f27ab
public loc_7f27b5
public loc_7f27f4
.text segment byte public use32 'CODE'
_RwMatrixQueryRotate:
sub esp, 090h
push esi
mov esi, dword ptr [esp + 098h]
lea eax, [esp + 8]
mov dword ptr [esp + 020h], 1
fld dword ptr [esi]
fadd dword ptr [esi + 014h]
push eax
fadd dword ptr [esi + 028h]
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 8]
fld dword ptr [esi + 018h]
fsub dword ptr [esi + 024h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi + 020h]
fsub dword ptr [esi + 8]
fstp dword ptr [esp + 010h]
fld dword ptr [esi + 4]
fsub dword ptr [esi + 010h]
fstp dword ptr [esp + 014h]
call near ptr _Z11RwV3dLengthPK5RwV3d
fcom dword ptr ds:[fZero]
mov ecx, dword ptr [esp + 0A0h]
add esp, 4
fnstsw ax
and eax, 04100h
jne short loc_7f27ab
fld dword ptr ds:[fOne]
fdiv st(0), st(1)
fld dword ptr [esp + 8]
fmul st(0), st(1)
fstp dword ptr [ecx]
fld dword ptr [esp + 0Ch]
fmul st(0), st(1)
fstp dword ptr [ecx + 4]
fmul dword ptr [esp + 010h]
fstp dword ptr [ecx + 8]
jmp short loc_7f27b5
loc_7f27ab:
xor eax, eax
mov dword ptr [ecx], eax
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], eax
loc_7f27b5:
fld st(0)
fld dword ptr [esp + 4]
fpatan
mov edx, dword ptr [esp + 0A0h]
fmul dword ptr ds:[unk_884634]
fstp dword ptr [edx]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jp short loc_7f27f4
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_7f27f4
push ecx
push esi
call near ptr _MatrixQueryRotateDegenerateUnitAxis
add esp, 8
loc_7f27f4:
fld dword ptr ds:[fOne]
fsub dword ptr [esi]
mov eax, dword ptr [esp + 020h]
lea ecx, [esp + 014h]
and eax, 0FFFDFFFFh
mov dword ptr [esp + 08Ch], 0
fstp dword ptr [esp + 054h]
fld dword ptr [esi + 4]
fchs
fstp dword ptr [esp + 058h]
fld dword ptr [esi + 8]
fchs
fstp dword ptr [esp + 05Ch]
fld dword ptr [esi + 010h]
fchs
fstp dword ptr [esp + 064h]
fld dword ptr [esi + 014h]
fsubr dword ptr ds:[fOne]
mov dword ptr [esp + 060h], eax
mov dword ptr [esp + 020h], eax
lea eax, [esp + 054h]
mov dword ptr [esp + 088h], 0
fstp dword ptr [esp + 068h]
fld dword ptr [esi + 018h]
fchs
fstp dword ptr [esp + 06Ch]
fld dword ptr [esi + 020h]
fchs
fstp dword ptr [esp + 074h]
fld dword ptr [esi + 024h]
fchs
fstp dword ptr [esp + 078h]
fld dword ptr [esi + 028h]
fsubr dword ptr ds:[fOne]
push eax
push ecx
mov dword ptr [esp + 08Ch], 0
fstp dword ptr [esp + 084h]
call near ptr _MatrixInvertGeneric
mov eax, dword ptr [esp + 0ACh]
mov ecx, dword ptr [esp + 04Ch]
mov edx, eax
add esp, 8
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 048h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [edx + 8], ecx
fld dword ptr [esi + 030h]
fmul dword ptr [esp + 014h]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [esi + 030h]
fmul dword ptr [esp + 018h]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fld dword ptr [esi + 030h]
fmul dword ptr [esp + 01Ch]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
fld dword ptr [esi + 034h]
fmul dword ptr [esp + 024h]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [esi + 034h]
fmul dword ptr [esp + 028h]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fld dword ptr [esi + 034h]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
fld dword ptr [esi + 038h]
fmul dword ptr [esp + 034h]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [esi + 038h]
fmul dword ptr [esp + 038h]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fld dword ptr [esi + 038h]
fmul dword ptr [esp + 03Ch]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
mov eax, esi
pop esi
add esp, 090h
ret
db 090h,090h,090h
.text ends
end
