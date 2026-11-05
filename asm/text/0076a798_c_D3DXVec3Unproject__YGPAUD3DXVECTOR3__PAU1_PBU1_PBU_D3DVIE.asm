.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXMatrixInverse@12:near
extern _D3DXMatrixMultiply@12:near
extern _D3DXVec3TransformCoord@12:near
extern fOne:byte
extern unk_858c54:byte
public ?c_D3DXVec3Unproject@@YGPAUD3DXVECTOR3@@PAU1@PBU1@PBU_D3DVIEWPORT9@@PBUD3DXMATRIX@@33@Z
public loc_76a7dc
public loc_76a83e
public loc_76a841
public loc_76a844
public loc_76a848
public loc_76a84b
public loc_76a84e
public loc_76a84f
public loc_76a852
public loc_76a864
public loc_76a873
public loc_76a87e
public loc_76a893
public loc_76a8a8
public loc_76a8c7
public loc_76a8da
public loc_76a902
public loc_76a90d
public loc_76a91e
.text segment byte public use32 'CODE'
?c_D3DXVec3Unproject@@YGPAUD3DXVECTOR3@@PAU1@PBU1@PBU_D3DVIEWPORT9@@PBUD3DXMATRIX@@33@Z:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 044h
mov ecx, dword ptr [ebp + 01Ch]
xor eax, eax
push ebx
mov ebx, dword ptr [ebp + 014h]
push esi
xor esi, esi
cmp ecx, esi
setne al
xor edx, edx
push edi
mov edi, dword ptr [ebp + 018h]
shl eax, 1
cmp edi, esi
setne dl
or eax, edx
xor edx, edx
shl eax, 1
cmp ebx, esi
setne dl
or eax, edx
cmp eax, 7
db 0Fh,087h,0A9h,00h,00h,00h ; ja 0x76a87e
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x76a91e]
dd offset loc_76a91e
loc_76a7dc:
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
jmp short loc_76a87e
loc_76a83e:
push ebx
jmp short loc_76a873
loc_76a841:
push edi
jmp short loc_76a873
loc_76a844:
push ebx
push edi
jmp short loc_76a864
loc_76a848:
push ecx
jmp short loc_76a873
loc_76a84b:
push ebx
jmp short loc_76a84f
loc_76a84e:
push edi
loc_76a84f:
push ecx
jmp short loc_76a864
loc_76a852:
push edi
push ecx
lea eax, [esp + 018h]
push eax
call near ptr _D3DXMatrixMultiply@12
push ebx
lea eax, [esp + 014h]
push eax
loc_76a864:
lea eax, [esp + 018h]
push eax
call near ptr _D3DXMatrixMultiply@12
lea eax, [esp + 010h]
push eax
loc_76a873:
lea eax, [esp + 014h]
push esi
push eax
call near ptr _D3DXMatrixInverse@12
loc_76a87e:
mov eax, dword ptr [ebp + 010h]
cmp eax, esi
je short loc_76a902
mov ecx, dword ptr [eax]
fild dword ptr [eax]
test ecx, ecx
jge short loc_76a893
fadd dword ptr ds:[unk_858c54]
loc_76a893:
mov ecx, dword ptr [ebp + 0Ch]
fsubr dword ptr [ecx]
mov edx, dword ptr [eax + 8]
test edx, edx
fild dword ptr [eax + 8]
jge short loc_76a8a8
fadd dword ptr ds:[unk_858c54]
loc_76a8a8:
fdivp st(1), st(0)
mov esi, dword ptr [ebp + 8]
db 0DCh,0C0h ; fadd st(0), st(0)
fsub dword ptr ds:[fOne]
fstp dword ptr [esi]
mov edx, dword ptr [eax + 4]
test edx, edx
fild dword ptr [eax + 4]
jge short loc_76a8c7
fadd dword ptr ds:[unk_858c54]
loc_76a8c7:
fsubr dword ptr [ecx + 4]
mov edx, dword ptr [eax + 0Ch]
test edx, edx
fild dword ptr [eax + 0Ch]
jge short loc_76a8da
fadd dword ptr ds:[unk_858c54]
loc_76a8da:
fdivp st(1), st(0)
db 0DCh,0C0h ; fadd st(0), st(0)
fsub dword ptr ds:[fOne]
fchs
fstp dword ptr [esi + 4]
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 010h]
fld dword ptr [eax + 014h]
fsub dword ptr [eax + 010h]
lea eax, [esp + 010h]
push eax
fdivp st(1), st(0)
push esi
fstp dword ptr [esi + 8]
jmp short loc_76a90d
loc_76a902:
mov esi, dword ptr [ebp + 8]
lea eax, [esp + 010h]
push eax
push dword ptr [ebp + 0Ch]
loc_76a90d:
push esi
call near ptr _D3DXVec3TransformCoord@12
pop edi
mov eax, esi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 018h
loc_76a91e:
dd offset loc_76a7dc
dd offset loc_76a83e
dd offset loc_76a841
dd offset loc_76a844
dd offset loc_76a848
dd offset loc_76a84b
dd offset loc_76a84e
dd offset loc_76a852
.text ends
end
