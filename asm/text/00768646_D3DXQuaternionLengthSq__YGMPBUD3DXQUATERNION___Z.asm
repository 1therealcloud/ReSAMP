.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?D3DXQuaternionLengthSq@@YGMPBUD3DXQUATERNION@@@Z
.text segment byte public use32 'CODE'
?D3DXQuaternionLengthSq@@YGMPBUD3DXQUATERNION@@@Z:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 0Ch]
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fstp st(4)
fstp st(0)
fstp st(0)
fstp st(0)
ret 4
.text ends
end
