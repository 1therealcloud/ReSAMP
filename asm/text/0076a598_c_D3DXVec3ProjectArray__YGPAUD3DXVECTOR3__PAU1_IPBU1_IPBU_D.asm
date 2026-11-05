.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXMatrixMultiply@12:near
extern _D3DXVec3TransformCoordArray@24:near
extern unk_858b8c:byte
extern unk_858c54:byte
extern unk_858f40:byte
public ?c_D3DXVec3ProjectArray@@YGPAUD3DXVECTOR3@@PAU1@IPBU1@IPBU_D3DVIEWPORT9@@PBUD3DXMATRIX@@33I@Z
public loc_76a5e1
public loc_76a643
public loc_76a647
public loc_76a64b
public loc_76a64f
public loc_76a653
public loc_76a656
public loc_76a657
public loc_76a65a
public loc_76a66c
public loc_76a676
public loc_76a691
public loc_76a6c3
public loc_76a705
public loc_76a71e
public loc_76a75a
public loc_76a778
.text segment byte public use32 'CODE'
?c_D3DXVec3ProjectArray@@YGPAUD3DXVECTOR3@@PAU1@IPBU1@IPBU_D3DVIEWPORT9@@PBUD3DXMATRIX@@33I@Z:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 084h
mov ecx, dword ptr [ebp + 024h]
xor eax, eax
test ecx, ecx
setne al
push ebx
mov ebx, dword ptr [ebp + 01Ch]
xor edx, edx
push esi
push edi
mov edi, dword ptr [ebp + 020h]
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
db 0Fh,087h,09Ch,00h,00h,00h ; ja 0x76a676
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x76a778]
dd offset loc_76a778
loc_76a5e1:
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
jmp short loc_76a676
loc_76a643:
mov esi, ebx
jmp short loc_76a676
loc_76a647:
mov esi, edi
jmp short loc_76a676
loc_76a64b:
push ebx
push edi
jmp short loc_76a66c
loc_76a64f:
mov esi, ecx
jmp short loc_76a676
loc_76a653:
push ebx
jmp short loc_76a657
loc_76a656:
push edi
loc_76a657:
push ecx
jmp short loc_76a66c
loc_76a65a:
push edi
push ecx
lea eax, [esp + 018h]
push eax
call near ptr _D3DXMatrixMultiply@12
push ebx
lea eax, [esp + 014h]
push eax
loc_76a66c:
lea eax, [esp + 018h]
push eax
call near ptr _D3DXMatrixMultiply@12
loc_76a676:
mov eax, dword ptr [ebp + 018h]
test eax, eax
je near ptr loc_76a75a
mov ecx, dword ptr [eax + 8]
fild dword ptr [eax + 8]
test ecx, ecx
jge short loc_76a691
fadd dword ptr ds:[unk_858c54]
loc_76a691:
fmul dword ptr ds:[unk_858b8c]
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
fst dword ptr [esp + 050h]
fldz
fstp dword ptr [esp + 054h]
fldz
fstp dword ptr [esp + 058h]
fldz
fstp dword ptr [esp + 05Ch]
fldz
fstp dword ptr [esp + 060h]
fild dword ptr [eax + 0Ch]
jge short loc_76a6c3
fadd dword ptr ds:[unk_858c54]
loc_76a6c3:
fld dword ptr ds:[unk_858f40]
mov ecx, dword ptr [eax]
test ecx, ecx
fmul st(0), st(1)
fstp dword ptr [esp + 064h]
fldz
fstp dword ptr [esp + 068h]
fldz
fstp dword ptr [esp + 06Ch]
fldz
fstp dword ptr [esp + 070h]
fldz
fstp dword ptr [esp + 074h]
fld dword ptr [eax + 014h]
fsub dword ptr [eax + 010h]
fstp dword ptr [esp + 078h]
fldz
fstp dword ptr [esp + 07Ch]
fild dword ptr [eax]
jge short loc_76a705
fadd dword ptr ds:[unk_858c54]
loc_76a705:
mov ecx, dword ptr [eax + 4]
fadd st(0), st(2)
test ecx, ecx
fstp dword ptr [esp + 080h]
fild dword ptr [eax + 4]
jge short loc_76a71e
fadd dword ptr ds:[unk_858c54]
loc_76a71e:
mov eax, dword ptr [eax + 010h]
fld st(1)
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [esp + 088h], eax
lea eax, [esp + 050h]
push eax
faddp st(1), st(0)
push esi
lea eax, [esp + 018h]
push eax
fstp dword ptr [esp + 090h]
fstp st(0)
fstp st(0)
fld1
fstp dword ptr [esp + 098h]
call near ptr _D3DXMatrixMultiply@12
lea esi, [esp + 010h]
loc_76a75a:
push dword ptr [ebp + 028h]
push esi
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
loc_76a778:
dd offset loc_76a5e1
dd offset loc_76a643
dd offset loc_76a647
dd offset loc_76a64b
dd offset loc_76a64f
dd offset loc_76a653
dd offset loc_76a656
dd offset loc_76a65a
.text ends
end
