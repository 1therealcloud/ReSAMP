.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXMatrixMultiply@12:near
extern _D3DXVec3TransformCoord@12:near
extern fOne:byte
extern unk_858b8c:byte
extern unk_858c54:byte
public ?c_D3DXVec3Project@@YGPAUD3DXVECTOR3@@PAU1@PBU1@PBU_D3DVIEWPORT9@@PBUD3DXMATRIX@@33@Z
public loc_76a451
public loc_76a4b3
public loc_76a4b7
public loc_76a4bb
public loc_76a4bf
public loc_76a4c3
public loc_76a4c6
public loc_76a4c7
public loc_76a4ca
public loc_76a4dc
public loc_76a4e6
public loc_76a512
public loc_76a528
public loc_76a541
public loc_76a559
public loc_76a56d
public loc_76a578
.text segment byte public use32 'CODE'
?c_D3DXVec3Project@@YGPAUD3DXVECTOR3@@PAU1@PBU1@PBU_D3DVIEWPORT9@@PBUD3DXMATRIX@@33@Z:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 044h
mov ecx, dword ptr [ebp + 01Ch]
xor eax, eax
test ecx, ecx
setne al
push ebx
mov ebx, dword ptr [ebp + 014h]
xor edx, edx
push esi
push edi
mov edi, dword ptr [ebp + 018h]
shl eax, 1
test edi, edi
setne dl
lea esi, [esp + 010h]
or eax, edx
xor edx, edx
shl eax, 1
test ebx, ebx
setne dl
or eax, edx
cmp eax, 7
db 0Fh,087h,09Ch,00h,00h,00h ; ja 0x76a4e6
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x76a578]
dd offset loc_76a578
loc_76a451:
fldz
fstp dword ptr [esp + 048h]
fldz
fstp dword ptr [esp + 044h]
fldz
fstp dword ptr [esp + 040h]
fldz
fstp dword ptr [esp + 03Ch]
fldz
fstp dword ptr [esp + 034h]
fldz
fstp dword ptr [esp + 030h]
fldz
fstp dword ptr [esp + 02Ch]
fldz
fstp dword ptr [esp + 028h]
fldz
fstp dword ptr [esp + 020h]
fldz
fstp dword ptr [esp + 01Ch]
fldz
fstp dword ptr [esp + 018h]
fldz
fstp dword ptr [esp + 014h]
fld1
fstp dword ptr [esp + 04Ch]
fld1
fstp dword ptr [esp + 038h]
fld1
fstp dword ptr [esp + 024h]
fld1
fstp dword ptr [esp + 010h]
jmp short loc_76a4e6
loc_76a4b3:
mov esi, ebx
jmp short loc_76a4e6
loc_76a4b7:
mov esi, edi
jmp short loc_76a4e6
loc_76a4bb:
push ebx
push edi
jmp short loc_76a4dc
loc_76a4bf:
mov esi, ecx
jmp short loc_76a4e6
loc_76a4c3:
push ebx
jmp short loc_76a4c7
loc_76a4c6:
push edi
loc_76a4c7:
push ecx
jmp short loc_76a4dc
loc_76a4ca:
push edi
push ecx
lea eax, [esp + 018h]
push eax
call near ptr _D3DXMatrixMultiply@12
push ebx
lea eax, [esp + 014h]
push eax
loc_76a4dc:
lea eax, [esp + 018h]
push eax
call near ptr _D3DXMatrixMultiply@12
loc_76a4e6:
push esi
push dword ptr [ebp + 0Ch]
mov esi, dword ptr [ebp + 8]
push esi
call near ptr _D3DXVec3TransformCoord@12
mov eax, dword ptr [ebp + 010h]
test eax, eax
je short loc_76a56d
fld dword ptr [esi]
mov ecx, dword ptr [eax + 8]
test ecx, ecx
fadd dword ptr ds:[fOne]
fild dword ptr [eax + 8]
jge short loc_76a512
fadd dword ptr ds:[unk_858c54]
loc_76a512:
mov ecx, dword ptr [eax]
fmulp st(1), st(0)
test ecx, ecx
fmul dword ptr ds:[unk_858b8c]
fild dword ptr [eax]
jge short loc_76a528
fadd dword ptr ds:[unk_858c54]
loc_76a528:
faddp st(1), st(0)
fstp dword ptr [esi]
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
fld1
fsub dword ptr [esi + 4]
fild dword ptr [eax + 0Ch]
jge short loc_76a541
fadd dword ptr ds:[unk_858c54]
loc_76a541:
mov ecx, dword ptr [eax + 4]
fmulp st(1), st(0)
test ecx, ecx
fmul dword ptr ds:[unk_858b8c]
fild dword ptr [eax + 4]
jge short loc_76a559
fadd dword ptr ds:[unk_858c54]
loc_76a559:
faddp st(1), st(0)
fstp dword ptr [esi + 4]
fld dword ptr [eax + 014h]
fsub dword ptr [eax + 010h]
fmul dword ptr [esi + 8]
fadd dword ptr [eax + 010h]
fstp dword ptr [esi + 8]
loc_76a56d:
pop edi
mov eax, esi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 018h
loc_76a578:
dd offset loc_76a451
dd offset loc_76a4b3
dd offset loc_76a4b7
dd offset loc_76a4bb
dd offset loc_76a4bf
dd offset loc_76a4c3
dd offset loc_76a4c6
dd offset loc_76a4ca
.text ends
end
