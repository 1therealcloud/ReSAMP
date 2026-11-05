.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXMatrixScaling@@YGPAUD3DXMATRIX@@PAU1@MMM@Z
.text segment byte public use32 'CODE'
?c_D3DXMatrixScaling@@YGPAUD3DXMATRIX@@PAU1@MMM@Z:
mov eax, dword ptr [esp + 4]
fldz
fstp dword ptr [eax + 038h]
mov ecx, dword ptr [esp + 8]
fldz
mov dword ptr [eax], ecx
fstp dword ptr [eax + 034h]
mov ecx, dword ptr [esp + 0Ch]
fldz
mov dword ptr [eax + 014h], ecx
mov ecx, dword ptr [esp + 010h]
fstp dword ptr [eax + 030h]
mov dword ptr [eax + 028h], ecx
fldz
fstp dword ptr [eax + 02Ch]
fldz
fstp dword ptr [eax + 024h]
fldz
fstp dword ptr [eax + 020h]
fldz
fstp dword ptr [eax + 01Ch]
fldz
fstp dword ptr [eax + 018h]
fldz
fstp dword ptr [eax + 010h]
fldz
fstp dword ptr [eax + 0Ch]
fldz
fstp dword ptr [eax + 8]
fldz
fstp dword ptr [eax + 4]
fld1
fstp dword ptr [eax + 03Ch]
ret 010h
.text ends
end
