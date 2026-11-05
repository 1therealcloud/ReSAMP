.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXMatrixInverse@12:near
extern _D3DXMatrixMultiply@12:near
extern _D3DXVec3TransformCoordArray@24:near
extern fOne:byte
extern unk_858c54:byte
extern unk_858ca0:byte
public ?c_D3DXVec3UnprojectArray@@YGPAUD3DXVECTOR3@@PAU1@IPBU1@IPBU_D3DVIEWPORT9@@PBUD3DXMATRIX@@33I@Z
public loc_76a985
public loc_76a9e7
public loc_76a9ea
public loc_76a9ed
public loc_76a9f1
public loc_76a9f4
public loc_76a9f7
public loc_76a9f8
public loc_76a9fb
public loc_76aa0d
public loc_76aa1c
public loc_76aa27
public loc_76aa42
public loc_76aa58
public loc_76aad2
public loc_76aaef
public loc_76ab2d
public loc_76ab4f
.text segment byte public use32 'CODE'
?c_D3DXVec3UnprojectArray@@YGPAUD3DXVECTOR3@@PAU1@IPBU1@IPBU_D3DVIEWPORT9@@PBUD3DXMATRIX@@33I@Z:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 094h
mov ecx, dword ptr [ebp + 024h]
xor eax, eax
push ebx
mov ebx, dword ptr [ebp + 01Ch]
push esi
xor esi, esi
cmp ecx, esi
setne al
xor edx, edx
push edi
mov edi, dword ptr [ebp + 020h]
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
db 0Fh,087h,0A9h,00h,00h,00h ; ja 0x76aa27
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x76ab4f]
dd offset loc_76ab4f
loc_76a985:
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
jmp short loc_76aa27
loc_76a9e7:
push ebx
jmp short loc_76aa1c
loc_76a9ea:
push edi
jmp short loc_76aa1c
loc_76a9ed:
push ebx
push edi
jmp short loc_76aa0d
loc_76a9f1:
push ecx
jmp short loc_76aa1c
loc_76a9f4:
push ebx
jmp short loc_76a9f8
loc_76a9f7:
push edi
loc_76a9f8:
push ecx
jmp short loc_76aa0d
loc_76a9fb:
push edi
push ecx
lea eax, [esp + 018h]
push eax
call near ptr _D3DXMatrixMultiply@12
push ebx
lea eax, [esp + 014h]
push eax
loc_76aa0d:
lea eax, [esp + 018h]
push eax
call near ptr _D3DXMatrixMultiply@12
lea eax, [esp + 010h]
push eax
loc_76aa1c:
lea eax, [esp + 014h]
push esi
push eax
call near ptr _D3DXMatrixInverse@12
loc_76aa27:
mov eax, dword ptr [ebp + 018h]
cmp eax, esi
je near ptr loc_76ab2d
mov ecx, dword ptr [eax + 8]
fild dword ptr [eax + 8]
test ecx, ecx
jge short loc_76aa42
fadd dword ptr ds:[unk_858c54]
loc_76aa42:
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
fdivr dword ptr ds:[unk_858ca0]
fild dword ptr [eax + 0Ch]
jge short loc_76aa58
fadd dword ptr ds:[unk_858c54]
loc_76aa58:
fdivr dword ptr ds:[unk_858ca0]
mov ecx, dword ptr [eax]
test ecx, ecx
fld dword ptr ds:[fOne]
fld dword ptr [eax + 014h]
fsub dword ptr [eax + 010h]
fdivr st(0), st(1)
fst dword ptr [esp + 0Ch]
fld st(3)
fstp dword ptr [esp + 060h]
fldz
fstp dword ptr [esp + 064h]
fldz
fstp dword ptr [esp + 068h]
fldz
fstp dword ptr [esp + 06Ch]
fldz
fstp dword ptr [esp + 070h]
fld st(2)
fchs
fstp dword ptr [esp + 074h]
fldz
fstp dword ptr [esp + 078h]
fldz
fstp dword ptr [esp + 07Ch]
fldz
fstp dword ptr [esp + 080h]
fldz
fstp dword ptr [esp + 084h]
fstp dword ptr [esp + 088h]
fldz
fstp dword ptr [esp + 08Ch]
fild dword ptr [eax]
jge short loc_76aad2
fadd dword ptr ds:[unk_858c54]
loc_76aad2:
mov ecx, dword ptr [eax + 4]
test ecx, ecx
fmul st(0), st(3)
fchs
fsub st(0), st(1)
fstp dword ptr [esp + 090h]
fild dword ptr [eax + 4]
jge short loc_76aaef
fadd dword ptr ds:[unk_858c54]
loc_76aaef:
fmul st(0), st(2)
fsub st(0), st(1)
fstp dword ptr [esp + 094h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [eax + 010h]
lea eax, [esp + 060h]
push eax
lea eax, [esp + 014h]
fchs
push eax
fstp dword ptr [esp + 0A0h]
lea eax, [esp + 018h]
fld1
push eax
fstp dword ptr [esp + 0A8h]
call near ptr _D3DXMatrixMultiply@12
loc_76ab2d:
push dword ptr [ebp + 028h]
lea eax, [esp + 014h]
push eax
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr _D3DXVec3TransformCoordArray@24
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 024h
loc_76ab4f:
dd offset loc_76a985
dd offset loc_76a9e7
dd offset loc_76a9ea
dd offset loc_76a9ed
dd offset loc_76a9f1
dd offset loc_76a9f4
dd offset loc_76a9f7
dd offset loc_76a9fb
.text ends
end
