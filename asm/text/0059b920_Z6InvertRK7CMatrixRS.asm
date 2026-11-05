.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fMinusOne:byte
public _Z6InvertRK7CMatrixRS_
.text segment byte public use32 'CODE'
_Z6InvertRK7CMatrixRS_:
mov eax, dword ptr [esp + 8]
xor ecx, ecx
mov dword ptr [eax + 030h], ecx
mov dword ptr [eax + 034h], ecx
mov dword ptr [eax + 038h], ecx
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 010h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [ecx + 020h]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 010h], edx
mov edx, dword ptr [ecx + 014h]
mov dword ptr [eax + 014h], edx
mov edx, dword ptr [ecx + 024h]
mov dword ptr [eax + 018h], edx
mov edx, dword ptr [ecx + 8]
mov dword ptr [eax + 020h], edx
mov edx, dword ptr [ecx + 018h]
mov dword ptr [eax + 024h], edx
mov edx, dword ptr [ecx + 028h]
mov dword ptr [eax + 028h], edx
fld dword ptr [ecx + 030h]
fmul dword ptr [eax]
fstp dword ptr [eax + 030h]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 030h]
fstp dword ptr [eax + 034h]
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 030h]
fstp dword ptr [eax + 038h]
fld dword ptr [ecx + 034h]
fmul dword ptr [eax + 010h]
fadd dword ptr [eax + 030h]
fstp dword ptr [eax + 030h]
fld dword ptr [eax + 014h]
fmul dword ptr [ecx + 034h]
fadd dword ptr [eax + 034h]
fstp dword ptr [eax + 034h]
fld dword ptr [eax + 018h]
fmul dword ptr [ecx + 034h]
fadd dword ptr [eax + 038h]
fstp dword ptr [eax + 038h]
fld dword ptr [eax + 020h]
fmul dword ptr [ecx + 038h]
fadd dword ptr [eax + 030h]
fstp dword ptr [eax + 030h]
fld dword ptr [ecx + 038h]
fmul dword ptr [eax + 024h]
fadd dword ptr [eax + 034h]
fstp dword ptr [eax + 034h]
fld dword ptr [eax + 028h]
fmul dword ptr [ecx + 038h]
fadd dword ptr [eax + 038h]
fstp dword ptr [eax + 038h]
fld dword ptr [eax + 030h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [eax + 030h]
fld dword ptr [eax + 034h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [eax + 034h]
fld dword ptr [eax + 038h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [eax + 038h]
ret
db 090h,090h
.text ends
end
