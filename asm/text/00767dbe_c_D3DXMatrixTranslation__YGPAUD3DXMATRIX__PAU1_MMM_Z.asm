.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXMatrixTranslation@@YGPAUD3DXMATRIX@@PAU1@MMM@Z
.text segment byte public use32 'CODE'
?c_D3DXMatrixTranslation@@YGPAUD3DXMATRIX@@PAU1@MMM@Z:
mov eax, dword ptr [esp + 4]
fldz
fstp dword ptr [eax + 02Ch]
mov ecx, dword ptr [esp + 8]
fldz
mov dword ptr [eax + 030h], ecx
fstp dword ptr [eax + 024h]
mov ecx, dword ptr [esp + 0Ch]
fldz
mov dword ptr [eax + 034h], ecx
mov ecx, dword ptr [esp + 010h]
fstp dword ptr [eax + 020h]
mov dword ptr [eax + 038h], ecx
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
fld1
fstp dword ptr [eax + 028h]
fld1
fstp dword ptr [eax + 014h]
fld1
fstp dword ptr [eax]
ret 010h
.text ends
end
