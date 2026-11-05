.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
public _MatrixInvertGeneric
public loc_7f21c7
.text segment byte public use32 'CODE'
_MatrixInvertGeneric:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
fld dword ptr [ecx + 028h]
fmul dword ptr [ecx + 014h]
fld dword ptr [ecx + 024h]
fmul dword ptr [ecx + 018h]
fsubp st(1), st(0)
fstp dword ptr [eax]
fld dword ptr [ecx + 028h]
fmul dword ptr [ecx + 4]
fld dword ptr [ecx + 024h]
fmul dword ptr [ecx + 8]
fsubp st(1), st(0)
fchs
fstp dword ptr [eax + 4]
fld dword ptr [ecx + 018h]
fmul dword ptr [ecx + 4]
fld dword ptr [ecx + 014h]
fmul dword ptr [ecx + 8]
fsubp st(1), st(0)
fst dword ptr [eax + 8]
fld dword ptr [ecx + 010h]
fmul dword ptr [eax + 4]
fld dword ptr [ecx + 020h]
fmul st(0), st(2)
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [ecx]
faddp st(1), st(0)
fstp dword ptr [esp + 8]
mov edx, dword ptr [esp + 8]
fstp st(0)
fld dword ptr ds:[fOne]
test edx, edx
je short loc_7f21c7
fdiv dword ptr [esp + 8]
loc_7f21c7:
fld st(0)
fmul dword ptr [eax]
fst dword ptr [eax]
fld st(1)
fmul dword ptr [eax + 4]
fst dword ptr [esp + 8]
fstp dword ptr [eax + 4]
fld st(1)
fmul dword ptr [eax + 8]
fstp dword ptr [eax + 8]
fld dword ptr [ecx + 028h]
fmul dword ptr [ecx + 010h]
fld dword ptr [ecx + 020h]
fmul dword ptr [ecx + 018h]
fsubp st(1), st(0)
fmul st(0), st(2)
fchs
fstp dword ptr [eax + 010h]
fld dword ptr [ecx + 028h]
fmul dword ptr [ecx]
fld dword ptr [ecx + 020h]
fmul dword ptr [ecx + 8]
fsubp st(1), st(0)
fmul st(0), st(2)
fstp dword ptr [eax + 014h]
fld dword ptr [ecx + 018h]
fmul dword ptr [ecx]
fld dword ptr [ecx + 010h]
fmul dword ptr [ecx + 8]
fsubp st(1), st(0)
fmul st(0), st(2)
fchs
fstp dword ptr [eax + 018h]
fld dword ptr [ecx + 024h]
fmul dword ptr [ecx + 010h]
fld dword ptr [ecx + 020h]
fmul dword ptr [ecx + 014h]
fsubp st(1), st(0)
fmul st(0), st(2)
fstp dword ptr [eax + 020h]
fld dword ptr [ecx + 024h]
fmul dword ptr [ecx]
fld dword ptr [ecx + 020h]
fmul dword ptr [ecx + 4]
fsubp st(1), st(0)
fmul st(0), st(2)
fchs
fstp dword ptr [eax + 024h]
fld dword ptr [ecx + 014h]
fmul dword ptr [ecx]
fld dword ptr [ecx + 010h]
fmul dword ptr [ecx + 4]
fsubp st(1), st(0)
fmul st(0), st(2)
fstp dword ptr [eax + 028h]
fld dword ptr [eax + 020h]
fmul dword ptr [ecx + 038h]
fld dword ptr [ecx + 034h]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fld dword ptr [ecx + 030h]
fmul st(0), st(2)
faddp st(1), st(0)
fchs
fstp dword ptr [eax + 030h]
fstp st(0)
fstp st(0)
fld dword ptr [eax + 024h]
fmul dword ptr [ecx + 038h]
fld dword ptr [ecx + 034h]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fld dword ptr [ecx + 030h]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
fchs
fstp dword ptr [eax + 034h]
fld dword ptr [ecx + 034h]
fmul dword ptr [eax + 018h]
fld dword ptr [ecx + 030h]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld dword ptr [eax + 028h]
fmul dword ptr [ecx + 038h]
mov dword ptr [eax + 0Ch], 0
faddp st(1), st(0)
fchs
fstp dword ptr [eax + 038h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
