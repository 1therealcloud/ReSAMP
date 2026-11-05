.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXPlaneNormalize@8:near
extern fOne:byte
extern unk_858b18:byte
public ?c_D3DXMatrixReflect@@YGPAUD3DXMATRIX@@PAU1@PBUD3DXPLANE@@@Z
.text segment byte public use32 'CODE'
?c_D3DXMatrixReflect@@YGPAUD3DXMATRIX@@PAU1@PBUD3DXPLANE@@@Z:
push ebp
mov ebp, esp
sub esp, 010h
push dword ptr [ebp + 0Ch]
lea eax, [ebp - 010h]
push eax
call near ptr _D3DXPlaneNormalize@8
fld dword ptr [ebp - 010h]
fmul dword ptr ds:[unk_858b18]
mov eax, dword ptr [ebp + 8]
fld dword ptr [ebp - 0Ch]
fmul dword ptr ds:[unk_858b18]
fld dword ptr [ebp - 8]
fmul dword ptr ds:[unk_858b18]
fst dword ptr [ebp + 0Ch]
fld dword ptr ds:[fOne]
fld dword ptr [ebp - 010h]
fmul st(0), st(4)
fadd st(0), st(1)
fstp dword ptr [eax]
fld st(2)
fmul dword ptr [ebp - 010h]
fstp dword ptr [eax + 4]
fld st(1)
fmul dword ptr [ebp - 010h]
fstp dword ptr [eax + 8]
fldz
fstp dword ptr [eax + 0Ch]
fld dword ptr [ebp - 0Ch]
fmul st(0), st(4)
fstp dword ptr [eax + 010h]
fld dword ptr [ebp - 0Ch]
fmul st(0), st(3)
fadd st(0), st(1)
fstp dword ptr [eax + 014h]
fld st(1)
fmul dword ptr [ebp - 0Ch]
fstp dword ptr [eax + 018h]
fldz
fstp dword ptr [eax + 01Ch]
fld dword ptr [ebp - 8]
fmul st(0), st(4)
fstp dword ptr [eax + 020h]
fld dword ptr [ebp - 8]
fmul st(0), st(3)
fstp dword ptr [eax + 024h]
fld dword ptr [ebp - 8]
fmul st(0), st(2)
fadd st(0), st(1)
fstp dword ptr [eax + 028h]
fstp st(0)
fstp st(0)
fldz
fstp dword ptr [eax + 02Ch]
fld dword ptr [ebp - 4]
fmul st(0), st(2)
fstp dword ptr [eax + 030h]
fld dword ptr [ebp - 4]
fmul st(0), st(1)
fstp dword ptr [eax + 034h]
fstp st(0)
fstp st(0)
fld dword ptr [ebp - 4]
fmul dword ptr [ebp + 0Ch]
fstp dword ptr [eax + 038h]
fld1
fstp dword ptr [eax + 03Ch]
leave
ret 8
.text ends
end
