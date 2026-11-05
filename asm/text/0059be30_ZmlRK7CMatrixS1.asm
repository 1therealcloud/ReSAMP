.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZmlRK7CMatrixS1_
.text segment byte public use32 'CODE'
_ZmlRK7CMatrixS1_:
sub esp, 04Ch
mov eax, dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 058h]
fld dword ptr [eax + 010h]
fmul dword ptr [ecx + 4]
push esi
fld dword ptr [eax]
xor edx, edx
fmul dword ptr [ecx]
push edi
mov dword ptr [esp + 8], edx
faddp st(1), st(0)
fld dword ptr [ecx + 8]
fmul dword ptr [eax + 020h]
faddp st(1), st(0)
fstp dword ptr [esp + 0Ch]
fld dword ptr [eax + 024h]
fmul dword ptr [ecx + 8]
fld dword ptr [eax + 4]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [eax + 014h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
fld dword ptr [eax + 018h]
fmul dword ptr [ecx + 4]
fld dword ptr [eax + 028h]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [ecx]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fstp dword ptr [esp + 014h]
fld dword ptr [ecx + 018h]
fmul dword ptr [eax + 020h]
fld dword ptr [eax + 010h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [ecx + 010h]
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [eax + 024h]
fmul dword ptr [ecx + 018h]
fld dword ptr [eax + 014h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fstp dword ptr [esp + 020h]
fld dword ptr [ecx + 010h]
fmul dword ptr [eax + 8]
fld dword ptr [eax + 028h]
fmul dword ptr [ecx + 018h]
faddp st(1), st(0)
fld dword ptr [eax + 018h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fstp dword ptr [esp + 024h]
fld dword ptr [eax + 010h]
fmul dword ptr [ecx + 024h]
fld dword ptr [ecx + 028h]
fmul dword ptr [eax + 020h]
faddp st(1), st(0)
fld dword ptr [ecx + 020h]
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esp + 02Ch]
fld dword ptr [eax + 024h]
fmul dword ptr [ecx + 028h]
fld dword ptr [eax + 014h]
fmul dword ptr [ecx + 024h]
faddp st(1), st(0)
fld dword ptr [ecx + 020h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fstp dword ptr [esp + 030h]
fld dword ptr [ecx + 020h]
fmul dword ptr [eax + 8]
fld dword ptr [eax + 028h]
fmul dword ptr [ecx + 028h]
lea esi, [esp + 0Ch]
faddp st(1), st(0)
fld dword ptr [eax + 018h]
fmul dword ptr [ecx + 024h]
faddp st(1), st(0)
fstp dword ptr [esp + 034h]
fld dword ptr [eax + 010h]
fmul dword ptr [ecx + 034h]
fld dword ptr [ecx + 038h]
fmul dword ptr [eax + 020h]
faddp st(1), st(0)
fld dword ptr [ecx + 030h]
fmul dword ptr [eax]
faddp st(1), st(0)
fadd dword ptr [eax + 030h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [ecx + 038h]
fmul dword ptr [eax + 024h]
fld dword ptr [ecx + 034h]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fld dword ptr [ecx + 030h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fadd dword ptr [eax + 034h]
fstp dword ptr [esp + 040h]
fld dword ptr [ecx + 030h]
fmul dword ptr [eax + 8]
fld dword ptr [eax + 018h]
fmul dword ptr [ecx + 034h]
faddp st(1), st(0)
fld dword ptr [eax + 028h]
fmul dword ptr [ecx + 038h]
mov ecx, 010h
faddp st(1), st(0)
fadd dword ptr [eax + 038h]
mov eax, dword ptr [esp + 058h]
mov edi, eax
mov dword ptr [eax + 040h], edx
fstp dword ptr [esp + 044h]
rep movsd
pop edi
mov dword ptr [eax + 044h], edx
pop esi
add esp, 04Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
