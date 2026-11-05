.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?D3DXPlaneDotCoord@@YGMPBUD3DXPLANE@@PBUD3DXVECTOR3@@@Z
.text segment byte public use32 'CODE'
?D3DXPlaneDotCoord@@YGMPBUD3DXPLANE@@PBUD3DXVECTOR3@@@Z:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 8]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [eax + 0Ch]
ret 8
.text ends
end
