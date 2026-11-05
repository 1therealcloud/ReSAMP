.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXMatrixDeterminant@@YGMPBUD3DXMATRIX@@@Z
.text segment byte public use32 'CODE'
?c_D3DXMatrixDeterminant@@YGMPBUD3DXMATRIX@@@Z:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 8]
fld dword ptr [eax + 028h]
fmul dword ptr [eax + 03Ch]
fld dword ptr [eax + 038h]
fmul dword ptr [eax + 02Ch]
fsubp st(1), st(0)
fld dword ptr [eax + 03Ch]
fmul dword ptr [eax + 024h]
fld dword ptr [eax + 034h]
fmul dword ptr [eax + 02Ch]
fsubp st(1), st(0)
fld dword ptr [eax + 038h]
fmul dword ptr [eax + 024h]
fld dword ptr [eax + 028h]
fmul dword ptr [eax + 034h]
fsubp st(1), st(0)
fld dword ptr [eax + 020h]
fmul dword ptr [eax + 03Ch]
fld dword ptr [eax + 030h]
fmul dword ptr [eax + 02Ch]
fsubp st(1), st(0)
fld dword ptr [eax + 038h]
fmul dword ptr [eax + 020h]
fld dword ptr [eax + 030h]
fmul dword ptr [eax + 028h]
fsubp st(1), st(0)
fld dword ptr [eax + 020h]
fmul dword ptr [eax + 034h]
fld dword ptr [eax + 030h]
fmul dword ptr [eax + 024h]
fsubp st(1), st(0)
fstp dword ptr [ebp + 8]
fld st(4)
fmul dword ptr [eax + 014h]
fld st(4)
fmul dword ptr [eax + 018h]
fsubp st(1), st(0)
fld st(3)
fmul dword ptr [eax + 01Ch]
faddp st(1), st(0)
fmul dword ptr [eax]
fld st(5)
fmul dword ptr [eax + 010h]
fld st(3)
fmul dword ptr [eax + 018h]
fsubp st(1), st(0)
fld st(2)
fmul dword ptr [eax + 01Ch]
faddp st(1), st(0)
fmul dword ptr [eax + 4]
fsubp st(1), st(0)
fld st(4)
fmul dword ptr [eax + 010h]
fld st(3)
fmul dword ptr [eax + 014h]
fsubp st(1), st(0)
fld dword ptr [ebp + 8]
fmul dword ptr [eax + 01Ch]
faddp st(1), st(0)
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld st(3)
fmul dword ptr [eax + 010h]
fld st(2)
fmul dword ptr [eax + 014h]
fsubp st(1), st(0)
fld dword ptr [ebp + 8]
fmul dword ptr [eax + 018h]
faddp st(1), st(0)
fmul dword ptr [eax + 0Ch]
fsubp st(1), st(0)
fstp st(5)
fstp st(0)
fstp st(0)
fstp st(0)
fstp st(0)
pop ebp
ret 4
.text ends
end
