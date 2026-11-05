.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwIntelx86AsmMatrixMultiply
_rwcseg segment byte public use32 'CODE'
__rwIntelx86AsmMatrixMultiply:
push ebp
mov ebp, esp
push eax
push ebx
push ecx
mov ebx, dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp + 8]
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld dword ptr [ebx]
fmul st(0), st(1)
fld dword ptr [ebx + 010h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [ebx + 020h]
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [ebx + 4]
fmul st(0), st(2)
fxch st(1)
fstp dword ptr [ecx]
fld dword ptr [ebx + 014h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [ebx + 024h]
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [ebx + 8]
fmulp st(2), st(0)
fstp dword ptr [ecx + 4]
fld dword ptr [ebx + 018h]
fmulp st(2), st(0)
faddp st(1), st(0)
fld dword ptr [ebx + 028h]
fmulp st(2), st(0)
faddp st(1), st(0)
fld dword ptr [eax + 018h]
fxch st(1)
fld dword ptr [eax + 014h]
fxch st(1)
fld dword ptr [eax + 010h]
fxch st(1)
fstp dword ptr [ecx + 8]
fld dword ptr [ebx]
fmul st(0), st(1)
fld dword ptr [ebx + 010h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [ebx + 020h]
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [ebx + 4]
fmul st(0), st(2)
fxch st(1)
fstp dword ptr [ecx + 010h]
fld dword ptr [ebx + 014h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [ebx + 024h]
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [ebx + 8]
fmulp st(2), st(0)
fstp dword ptr [ecx + 014h]
fld dword ptr [ebx + 018h]
fmulp st(2), st(0)
faddp st(1), st(0)
fld dword ptr [ebx + 028h]
fmulp st(2), st(0)
faddp st(1), st(0)
fld dword ptr [eax + 028h]
fxch st(1)
fld dword ptr [eax + 024h]
fxch st(1)
fld dword ptr [eax + 020h]
fxch st(1)
fstp dword ptr [ecx + 018h]
fld dword ptr [ebx]
fmul st(0), st(1)
fld dword ptr [ebx + 010h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [ebx + 020h]
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [ebx + 4]
fmul st(0), st(2)
fxch st(1)
fstp dword ptr [ecx + 020h]
fld dword ptr [ebx + 014h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [ebx + 024h]
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [ebx + 8]
fmulp st(2), st(0)
fstp dword ptr [ecx + 024h]
fld dword ptr [ebx + 018h]
fmulp st(2), st(0)
faddp st(1), st(0)
fld dword ptr [ebx + 028h]
fmulp st(2), st(0)
faddp st(1), st(0)
fld dword ptr [eax + 038h]
fxch st(1)
fld dword ptr [eax + 034h]
fxch st(1)
fld dword ptr [eax + 030h]
fxch st(1)
fstp dword ptr [ecx + 028h]
fld dword ptr [ebx]
fmul st(0), st(1)
fld dword ptr [ebx + 010h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [ebx + 020h]
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [ebx + 030h]
faddp st(1), st(0)
fld dword ptr [ebx + 4]
fmul st(0), st(2)
fxch st(1)
fstp dword ptr [ecx + 030h]
fld dword ptr [ebx + 014h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [ebx + 024h]
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [ebx + 034h]
faddp st(1), st(0)
fld dword ptr [ebx + 8]
fmulp st(2), st(0)
fstp dword ptr [ecx + 034h]
fld dword ptr [ebx + 018h]
fmulp st(2), st(0)
faddp st(1), st(0)
fld dword ptr [ebx + 028h]
fmulp st(2), st(0)
faddp st(1), st(0)
fld dword ptr [ebx + 038h]
faddp st(1), st(0)
fstp dword ptr [ecx + 038h]
pop ecx
pop ebx
pop eax
pop ebp
ret
db 0CCh
_rwcseg ends
end
