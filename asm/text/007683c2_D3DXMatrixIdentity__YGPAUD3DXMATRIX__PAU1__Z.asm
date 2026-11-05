.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?D3DXMatrixIdentity@@YGPAUD3DXMATRIX@@PAU1@@Z
.text segment byte public use32 'CODE'
?D3DXMatrixIdentity@@YGPAUD3DXMATRIX@@PAU1@@Z:
mov eax, dword ptr [esp + 4]
fldz
fstp dword ptr [eax + 038h]
fldz
fstp dword ptr [eax + 034h]
fldz
fstp dword ptr [eax + 030h]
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
fld1
fstp dword ptr [eax + 028h]
fld1
fstp dword ptr [eax + 014h]
fld1
fstp dword ptr [eax]
ret 4
.text ends
end
