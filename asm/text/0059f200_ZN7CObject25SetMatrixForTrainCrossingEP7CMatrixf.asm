.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CrossProductRK7CVectorS1_:near
extern fZero:byte
public _ZN7CObject25SetMatrixForTrainCrossingEP7CMatrixf
.text segment byte public use32 'CODE'
_ZN7CObject25SetMatrixForTrainCrossingEP7CMatrixf:
sub esp, 03Ch
push esi
mov esi, dword ptr [esp + 044h]
push esi
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 024h]
push ecx
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 03F800000h
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [esp + 054h]
fcos
lea edx, [esp + 010h]
push edx
lea eax, [esp + 044h]
push esi
push eax
fld dword ptr [esp + 034h]
fmul st(0), st(1)
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 038h]
fmul st(0), st(1)
fstp dword ptr [esp + 02Ch]
fmul dword ptr [esp + 03Ch]
fld dword ptr [esp + 060h]
fsin
fld dword ptr ds:[fZero]
fmul st(0), st(1)
fst dword ptr [esp + 040h]
fxch st(1)
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 040h]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 01Ch]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 048h]
fadd st(0), st(1)
fstp dword ptr [esp + 024h]
fstp st(0)
call near ptr _Z12CrossProductRK7CVectorS1_
mov ecx, dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 050h]
mov eax, dword ptr [esp + 054h]
mov dword ptr [esi + 020h], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 024h], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [esi + 028h], eax
mov eax, dword ptr [esp + 024h]
add esp, 018h
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 014h], edx
mov dword ptr [esi + 018h], eax
pop esi
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
