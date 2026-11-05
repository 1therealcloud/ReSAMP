.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXPlaneNormalize@8:near
public ?c_D3DXMatrixShadow@@YGPAUD3DXMATRIX@@PAU1@PBUD3DXVECTOR4@@PBUD3DXPLANE@@@Z
.text segment byte public use32 'CODE'
?c_D3DXMatrixShadow@@YGPAUD3DXMATRIX@@PAU1@PBUD3DXVECTOR4@@PBUD3DXPLANE@@@Z:
push ebp
mov ebp, esp
sub esp, 020h
push dword ptr [ebp + 010h]
lea eax, [ebp - 010h]
push eax
call near ptr _D3DXPlaneNormalize@8
fld dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp + 0Ch]
fmul dword ptr [ecx + 4]
mov eax, dword ptr [ebp + 8]
fld dword ptr [ebp - 010h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [ebp - 4]
fmul dword ptr [ecx + 0Ch]
faddp st(1), st(0)
fld dword ptr [ebp - 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [ebp - 010h]
fchs
fld dword ptr [ebp - 0Ch]
fchs
fld dword ptr [ebp - 8]
fchs
fst dword ptr [ebp - 018h]
fld dword ptr [ebp - 4]
fchs
fst dword ptr [ebp - 014h]
fld st(3)
fmul dword ptr [ecx]
fadd st(0), st(5)
fstp dword ptr [eax]
fld st(2)
fmul dword ptr [ecx]
fstp dword ptr [eax + 010h]
fld st(1)
fmul dword ptr [ecx]
fstp dword ptr [eax + 020h]
fld st(0)
fmul dword ptr [ecx]
fstp dword ptr [eax + 030h]
fld st(3)
fmul dword ptr [ecx + 4]
fstp dword ptr [eax + 4]
fld st(2)
fmul dword ptr [ecx + 4]
fadd st(0), st(5)
fstp dword ptr [eax + 014h]
fld st(1)
fmul dword ptr [ecx + 4]
fstp dword ptr [eax + 024h]
fld st(0)
fmul dword ptr [ecx + 4]
fstp dword ptr [eax + 034h]
fld st(3)
fmul dword ptr [ecx + 8]
fstp dword ptr [eax + 8]
fld st(2)
fmul dword ptr [ecx + 8]
fstp dword ptr [eax + 018h]
fld st(1)
fmul dword ptr [ecx + 8]
fadd st(0), st(5)
fstp dword ptr [eax + 028h]
fmul dword ptr [ecx + 8]
fstp dword ptr [eax + 038h]
fstp st(0)
fld st(1)
fmul dword ptr [ecx + 0Ch]
fstp dword ptr [eax + 0Ch]
fmul dword ptr [ecx + 0Ch]
fstp dword ptr [eax + 01Ch]
fstp st(0)
fld dword ptr [ebp - 018h]
fmul dword ptr [ecx + 0Ch]
fstp dword ptr [eax + 02Ch]
fld dword ptr [ebp - 014h]
fmul dword ptr [ecx + 0Ch]
fadd st(0), st(1)
fstp dword ptr [eax + 03Ch]
fstp st(0)
leave
ret 0Ch
.text ends
end
