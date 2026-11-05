.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXVec3Normalize@8:near
public ?c_D3DXMatrixRotationAxis@@YGPAUD3DXMATRIX@@PAU1@PBUD3DXVECTOR3@@M@Z
.text segment byte public use32 'CODE'
?c_D3DXMatrixRotationAxis@@YGPAUD3DXMATRIX@@PAU1@PBUD3DXVECTOR3@@M@Z:
push ebp
mov ebp, esp
sub esp, 01Ch
lea eax, [ebp - 4]
mov dword ptr [ebp - 0Ch], eax
push esi
lea eax, [ebp - 8]
push edi
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
mov edx, dword ptr [ebp - 0Ch]
fld dword ptr [ebp + 010h]
fsincos
fstp dword ptr [edx]
fstp dword ptr [eax]
fld1
mov esi, dword ptr [ebp + 0Ch]
fsub dword ptr [ebp - 4]
lea edi, [ebp - 01Ch]
movsd
lea eax, [ebp - 01Ch]
fstp dword ptr [ebp + 010h]
movsd
push eax
lea eax, [ebp - 01Ch]
push eax
movsd
call near ptr _D3DXVec3Normalize@8
mov eax, dword ptr [ebp + 8]
fld dword ptr [ebp + 010h]
fld dword ptr [ebp - 018h]
fmul dword ptr [ebp - 01Ch]
fmul st(0), st(1)
fstp dword ptr [ebp + 010h]
fld dword ptr [ebp - 014h]
fld dword ptr [ebp - 018h]
fmul st(0), st(1)
fmul st(0), st(2)
fld st(1)
fmul dword ptr [ebp - 01Ch]
fmul st(0), st(3)
fld dword ptr [ebp - 01Ch]
fmul dword ptr [ebp - 01Ch]
fmul st(0), st(4)
fadd dword ptr [ebp - 4]
fstp dword ptr [eax]
fld st(2)
fmul dword ptr [ebp - 8]
fld dword ptr [ebp + 010h]
fadd st(0), st(1)
fstp dword ptr [eax + 4]
fld dword ptr [ebp - 018h]
fmul dword ptr [ebp - 8]
fst dword ptr [ebp + 0Ch]
fld st(2)
fsub st(0), st(1)
fstp dword ptr [eax + 8]
fstp st(0)
fldz
fstp dword ptr [eax + 0Ch]
fld dword ptr [ebp + 010h]
fsub st(0), st(1)
fstp dword ptr [eax + 010h]
fstp st(0)
fld dword ptr [ebp - 018h]
fmul dword ptr [ebp - 018h]
fmul st(0), st(4)
fadd dword ptr [ebp - 4]
fstp dword ptr [eax + 014h]
fld dword ptr [ebp - 01Ch]
fmul dword ptr [ebp - 8]
fld st(0)
fadd st(0), st(3)
fstp dword ptr [eax + 018h]
fldz
fstp dword ptr [eax + 01Ch]
fld dword ptr [ebp + 0Ch]
fadd st(0), st(2)
fstp dword ptr [eax + 020h]
fld st(2)
fsub st(0), st(1)
fstp dword ptr [eax + 024h]
fstp st(0)
fstp st(0)
fstp st(0)
fld st(0)
fmul st(0), st(1)
fmul st(0), st(2)
fadd dword ptr [ebp - 4]
fstp dword ptr [eax + 028h]
pop edi
pop esi
fstp st(0)
fstp st(0)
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
ret 0Ch
.text ends
end
