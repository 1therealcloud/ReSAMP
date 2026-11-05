.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?D3DXVec2LengthSq@@YGMPBUD3DXVECTOR2@@@Z
.text segment byte public use32 'CODE'
?D3DXVec2LengthSq@@YGMPBUD3DXVECTOR2@@@Z:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
ret 4
.text ends
end
