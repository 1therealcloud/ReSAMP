.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXMatrixMultiply@12:near
extern _D3DXMatrixRotationQuaternion@8:near
extern _D3DXMatrixTranspose@8:near
public ?c_D3DXMatrixTransformation@@YGPAUD3DXMATRIX@@PAU1@PBUD3DXVECTOR3@@PBUD3DXQUATERNION@@1121@Z
public loc_76ade3
public loc_76ae09
public loc_76ae5d
public loc_76aead
public loc_76af09
public loc_76af0e
public loc_76af2f
.text segment byte public use32 'CODE'
?c_D3DXMatrixTransformation@@YGPAUD3DXMATRIX@@PAU1@PBUD3DXVECTOR3@@PBUD3DXQUATERNION@@1121@Z:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 0C8h
mov eax, dword ptr [ebp + 014h]
fldz
test eax, eax
push esi
push edi
je near ptr loc_76ae5d
cmp dword ptr [ebp + 010h], 0
je near ptr loc_76ae09
fstp dword ptr [esp + 048h]
mov ecx, dword ptr [eax]
fldz
push dword ptr [ebp + 010h]
fstp dword ptr [esp + 048h]
mov dword ptr [esp + 014h], ecx
fldz
mov ecx, dword ptr [eax + 4]
fstp dword ptr [esp + 044h]
mov eax, dword ptr [eax + 8]
fldz
mov dword ptr [esp + 03Ch], eax
lea eax, [esp + 054h]
fstp dword ptr [esp + 040h]
push eax
fldz
mov dword ptr [esp + 02Ch], ecx
fstp dword ptr [esp + 03Ch]
fldz
fstp dword ptr [esp + 038h]
fldz
fstp dword ptr [esp + 034h]
fldz
fstp dword ptr [esp + 030h]
fldz
fstp dword ptr [esp + 028h]
fldz
fstp dword ptr [esp + 024h]
fldz
fstp dword ptr [esp + 020h]
fldz
fstp dword ptr [esp + 01Ch]
fld1
fstp dword ptr [esp + 054h]
call near ptr _D3DXMatrixRotationQuaternion@8
mov edi, dword ptr [ebp + 0Ch]
test edi, edi
lea eax, [esp + 050h]
push eax
je near ptr loc_76ade3
lea eax, [esp + 094h]
push eax
call near ptr _D3DXMatrixTranspose@8
fldz
mov esi, dword ptr [ebp + 8]
fstp dword ptr [esi + 038h]
fldz
lea eax, [esp + 090h]
fstp dword ptr [esi + 034h]
push eax
fldz
push esi
push esi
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
fld1
fstp dword ptr [esi + 03Ch]
fld1
fstp dword ptr [esi + 028h]
fld1
fstp dword ptr [esi + 014h]
fld1
fstp dword ptr [esi]
fld dword ptr [edi]
fchs
fstp dword ptr [esi + 030h]
fld dword ptr [edi + 4]
fchs
fstp dword ptr [esi + 034h]
fld dword ptr [edi + 8]
fchs
fstp dword ptr [esi + 038h]
call near ptr _D3DXMatrixMultiply@12
lea eax, [esp + 010h]
push eax
push esi
push esi
call near ptr _D3DXMatrixMultiply@12
lea eax, [esp + 050h]
push eax
push esi
push esi
call near ptr _D3DXMatrixMultiply@12
fld dword ptr [esi + 030h]
fadd dword ptr [edi]
fstp dword ptr [esi + 030h]
fld dword ptr [edi + 4]
fadd dword ptr [esi + 034h]
fstp dword ptr [esi + 034h]
fld dword ptr [esi + 038h]
fadd dword ptr [edi + 8]
fstp dword ptr [esi + 038h]
jmp near ptr loc_76aead
loc_76ade3:
mov esi, dword ptr [ebp + 8]
push esi
call near ptr _D3DXMatrixTranspose@8
lea eax, [esp + 010h]
push eax
push esi
push esi
call near ptr _D3DXMatrixMultiply@12
lea eax, [esp + 050h]
push eax
push esi
push esi
call near ptr _D3DXMatrixMultiply@12
jmp near ptr loc_76aead
loc_76ae09:
mov esi, dword ptr [ebp + 8]
fstp dword ptr [esi + 038h]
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
fld1
mov ecx, dword ptr [eax]
mov dword ptr [esi], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esi + 014h], ecx
mov eax, dword ptr [eax + 8]
fstp dword ptr [esi + 03Ch]
mov dword ptr [esi + 028h], eax
jmp short loc_76aead
loc_76ae5d:
mov esi, dword ptr [ebp + 8]
fstp dword ptr [esi + 038h]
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
fld1
fstp dword ptr [esi + 03Ch]
fld1
fstp dword ptr [esi + 028h]
fld1
fstp dword ptr [esi + 014h]
fld1
fstp dword ptr [esi]
loc_76aead:
cmp dword ptr [ebp + 01Ch], 0
je short loc_76af0e
push dword ptr [ebp + 01Ch]
lea eax, [esp + 054h]
push eax
call near ptr _D3DXMatrixRotationQuaternion@8
mov edi, dword ptr [ebp + 018h]
test edi, edi
lea eax, [esp + 050h]
push eax
push esi
push esi
je short loc_76af09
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
fld dword ptr [esi + 030h]
fadd dword ptr [edi]
fstp dword ptr [esi + 030h]
fld dword ptr [esi + 034h]
fadd dword ptr [edi + 4]
fstp dword ptr [esi + 034h]
fld dword ptr [esi + 038h]
fadd dword ptr [edi + 8]
fstp dword ptr [esi + 038h]
jmp short loc_76af0e
loc_76af09:
call near ptr _D3DXMatrixMultiply@12
loc_76af0e:
mov eax, dword ptr [ebp + 020h]
test eax, eax
je short loc_76af2f
fld dword ptr [esi + 030h]
fadd dword ptr [eax]
fstp dword ptr [esi + 030h]
fld dword ptr [eax + 4]
fadd dword ptr [esi + 034h]
fstp dword ptr [esi + 034h]
fld dword ptr [eax + 8]
fadd dword ptr [esi + 038h]
fstp dword ptr [esi + 038h]
loc_76af2f:
pop edi
mov eax, esi
pop esi
mov esp, ebp
pop ebp
ret 01Ch
.text ends
end
