.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXPlaneFromPointNormal@@YGPAUD3DXPLANE@@PAU1@PBUD3DXVECTOR3@@1@Z
.text segment byte public use32 'CODE'
?c_D3DXPlaneFromPointNormal@@YGPAUD3DXPLANE@@PAU1@PBUD3DXVECTOR3@@1@Z:
mov ecx, dword ptr [esp + 0Ch]
fld dword ptr [ecx]
mov eax, dword ptr [esp + 4]
fstp dword ptr [eax]
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [esp + 8]
fld dword ptr [edx + 4]
fmul dword ptr [ecx + 4]
fld dword ptr [edx + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [edx]
fmul dword ptr [ecx]
faddp st(1), st(0)
fchs
fstp dword ptr [eax + 0Ch]
ret 0Ch
.text ends
end
