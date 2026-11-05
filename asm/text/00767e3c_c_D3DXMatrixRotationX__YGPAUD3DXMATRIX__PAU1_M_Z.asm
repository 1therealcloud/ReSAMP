.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXMatrixRotationX@@YGPAUD3DXMATRIX@@PAU1@M@Z
.text segment byte public use32 'CODE'
?c_D3DXMatrixRotationX@@YGPAUD3DXMATRIX@@PAU1@M@Z:
push ebp
mov ebp, esp
sub esp, 010h
lea eax, [ebp - 8]
mov dword ptr [ebp - 0Ch], eax
lea eax, [ebp - 4]
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
mov edx, dword ptr [ebp - 0Ch]
fld dword ptr [ebp + 0Ch]
fsincos
fstp dword ptr [edx]
fstp dword ptr [eax]
fld1
mov eax, dword ptr [ebp + 8]
fstp dword ptr [eax]
fldz
mov ecx, dword ptr [ebp - 4]
fstp dword ptr [eax + 4]
mov dword ptr [eax + 018h], ecx
fldz
fstp dword ptr [eax + 8]
fldz
fstp dword ptr [eax + 0Ch]
fldz
fstp dword ptr [eax + 010h]
fld dword ptr [ebp - 8]
fst dword ptr [eax + 014h]
fldz
fstp dword ptr [eax + 01Ch]
fldz
fstp dword ptr [eax + 020h]
fld dword ptr [ebp - 4]
fchs
fstp dword ptr [eax + 024h]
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
