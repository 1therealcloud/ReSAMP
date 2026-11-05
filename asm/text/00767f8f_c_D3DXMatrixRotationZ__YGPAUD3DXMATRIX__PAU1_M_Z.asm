.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXMatrixRotationZ@@YGPAUD3DXMATRIX@@PAU1@M@Z
.text segment byte public use32 'CODE'
?c_D3DXMatrixRotationZ@@YGPAUD3DXMATRIX@@PAU1@M@Z:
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
fld dword ptr [ebp - 8]
mov eax, dword ptr [ebp + 8]
fld st(0)
fstp dword ptr [eax]
mov ecx, dword ptr [ebp - 4]
fldz
mov dword ptr [eax + 4], ecx
fstp dword ptr [eax + 8]
fldz
fstp dword ptr [eax + 0Ch]
fld dword ptr [ebp - 4]
fchs
fstp dword ptr [eax + 010h]
fstp dword ptr [eax + 014h]
fldz
fstp dword ptr [eax + 018h]
fldz
fstp dword ptr [eax + 01Ch]
fldz
fstp dword ptr [eax + 020h]
fldz
fstp dword ptr [eax + 024h]
fld1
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
