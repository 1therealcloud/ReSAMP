.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXMatrixMultiply@12:near
extern _D3DXMatrixRotationQuaternion@8:near
public ?c_D3DXMatrixAffineTransformation@@YGPAUD3DXMATRIX@@PAU1@MPBUD3DXVECTOR3@@PBUD3DXQUATERNION@@1@Z
public loc_7684ce
public loc_7684d3
public loc_7684f4
.text segment byte public use32 'CODE'
?c_D3DXMatrixAffineTransformation@@YGPAUD3DXMATRIX@@PAU1@MPBUD3DXVECTOR3@@PBUD3DXQUATERNION@@1@Z:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 048h
cmp dword ptr [ebp + 014h], 0
fldz
push esi
mov esi, dword ptr [ebp + 8]
fstp dword ptr [esi + 038h]
push edi
fldz
fstp dword ptr [esi + 034h]
fldz
fstp dword ptr [esi + 030h]
fldz
fstp dword ptr [esi + 02Ch]
fldz
fstp dword ptr [esi + 024h]
fldz
fstp dword ptr [esi + 020h]
fldz
fstp dword ptr [esi + 01Ch]
fldz
fstp dword ptr [esi + 018h]
fldz
fstp dword ptr [esi + 010h]
fldz
fstp dword ptr [esi + 0Ch]
fldz
fstp dword ptr [esi + 8]
fldz
fstp dword ptr [esi + 4]
fld dword ptr [ebp + 0Ch]
fst dword ptr [esi]
fst dword ptr [esi + 014h]
fstp dword ptr [esi + 028h]
fld1
fstp dword ptr [esi + 03Ch]
je short loc_7684d3
push dword ptr [ebp + 014h]
lea eax, [esp + 014h]
push eax
call near ptr _D3DXMatrixRotationQuaternion@8
mov edi, dword ptr [ebp + 010h]
test edi, edi
lea eax, [esp + 010h]
push eax
push esi
push esi
je short loc_7684ce
fld dword ptr [esi + 030h]
fsub dword ptr [edi]
fstp dword ptr [esi + 030h]
fld dword ptr [esi + 034h]
fsub dword ptr [edi + 4]
fstp dword ptr [esi + 034h]
fld dword ptr [esi + 038h]
fsub dword ptr [edi + 8]
fstp dword ptr [esi + 038h]
call near ptr _D3DXMatrixMultiply@12
fld dword ptr [edi]
fadd dword ptr [esi + 030h]
fstp dword ptr [esi + 030h]
fld dword ptr [esi + 034h]
fadd dword ptr [edi + 4]
fstp dword ptr [esi + 034h]
fld dword ptr [edi + 8]
fadd dword ptr [esi + 038h]
fstp dword ptr [esi + 038h]
jmp short loc_7684d3
loc_7684ce:
call near ptr _D3DXMatrixMultiply@12
loc_7684d3:
mov eax, dword ptr [ebp + 018h]
test eax, eax
je short loc_7684f4
fld dword ptr [eax]
fadd dword ptr [esi + 030h]
fstp dword ptr [esi + 030h]
fld dword ptr [eax + 4]
fadd dword ptr [esi + 034h]
fstp dword ptr [esi + 034h]
fld dword ptr [eax + 8]
fadd dword ptr [esi + 038h]
fstp dword ptr [esi + 038h]
loc_7684f4:
pop edi
mov eax, esi
pop esi
mov esp, ebp
pop ebp
ret 014h
.text ends
end
