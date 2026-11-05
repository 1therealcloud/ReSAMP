.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858ca0:byte
public ?c_D3DXMatrixRotationQuaternion@@YGPAUD3DXMATRIX@@PAU1@PBUD3DXQUATERNION@@@Z
.text segment byte public use32 'CODE'
?c_D3DXMatrixRotationQuaternion@@YGPAUD3DXMATRIX@@PAU1@PBUD3DXQUATERNION@@@Z:
push ebp
mov ebp, esp
sub esp, 010h
mov eax, dword ptr [ebp + 0Ch]
fld dword ptr ds:[unk_858ca0]
fld dword ptr [eax]
fmul st(0), st(1)
fstp dword ptr [ebp - 4]
fld dword ptr [eax + 4]
fmul st(0), st(1)
fstp dword ptr [ebp + 0Ch]
fmul dword ptr [eax + 8]
fld dword ptr [ebp - 4]
fmul dword ptr [eax + 0Ch]
fld dword ptr [ebp + 0Ch]
fmul dword ptr [eax + 0Ch]
fld st(2)
fmul dword ptr [eax + 0Ch]
fld dword ptr [ebp - 4]
fmul dword ptr [eax]
fstp dword ptr [ebp - 010h]
fld dword ptr [ebp + 0Ch]
fmul dword ptr [eax]
fstp dword ptr [ebp - 4]
fld st(3)
fmul dword ptr [eax]
fstp dword ptr [ebp - 8]
fld dword ptr [ebp + 0Ch]
fmul dword ptr [eax + 4]
fstp dword ptr [ebp - 0Ch]
fld st(3)
fmul dword ptr [eax + 4]
fstp dword ptr [ebp + 0Ch]
fld st(3)
fmul dword ptr [eax + 8]
mov eax, dword ptr [ebp + 8]
fld1
fsub dword ptr [ebp - 0Ch]
fsub st(0), st(1)
fstp dword ptr [eax]
fld dword ptr [ebp - 4]
fadd st(0), st(2)
fstp dword ptr [eax + 4]
fld dword ptr [ebp - 8]
fsub st(0), st(3)
fstp dword ptr [eax + 8]
fldz
fstp dword ptr [eax + 0Ch]
fld dword ptr [ebp - 4]
fsub st(0), st(2)
fstp dword ptr [eax + 010h]
fld1
fsub dword ptr [ebp - 010h]
fst dword ptr [ebp + 8]
fsub st(0), st(1)
fstp dword ptr [eax + 014h]
fstp st(0)
fstp st(0)
fld dword ptr [ebp + 0Ch]
fadd st(0), st(2)
fstp dword ptr [eax + 018h]
fldz
fstp dword ptr [eax + 01Ch]
fld dword ptr [ebp - 8]
fadd st(0), st(1)
fstp dword ptr [eax + 020h]
fstp st(0)
fld dword ptr [ebp + 0Ch]
fsub st(0), st(1)
fstp dword ptr [eax + 024h]
fstp st(0)
fstp st(0)
fld dword ptr [ebp + 8]
fsub dword ptr [ebp - 0Ch]
fstp dword ptr [eax + 028h]
fldz
fstp dword ptr [eax + 02Ch]
fldz
fstp dword ptr [eax + 030h]
fldz
fstp dword ptr [eax + 034h]
fldz
fstp dword ptr [eax + 038h]
fld1
fstp dword ptr [eax + 03Ch]
leave
ret 8
.text ends
end
