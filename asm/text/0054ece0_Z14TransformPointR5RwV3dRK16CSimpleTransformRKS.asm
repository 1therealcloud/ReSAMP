.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z14TransformPointR5RwV3dRK16CSimpleTransformRKS_
.text segment byte public use32 'CODE'
_Z14TransformPointR5RwV3dRK16CSimpleTransformRKS_:
mov eax, dword ptr [esp + 8]
fld dword ptr [eax + 0Ch]
mov ecx, dword ptr [esp + 0Ch]
fcos
mov edx, dword ptr [esp + 4]
fld dword ptr [eax + 0Ch]
fsin
fld st(1)
fmul dword ptr [ecx]
fld st(1)
fmul dword ptr [ecx + 4]
fsubp st(1), st(0)
fadd dword ptr [eax]
fstp dword ptr [edx]
fxch st(1)
fmul dword ptr [ecx + 4]
fxch st(1)
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [eax + 4]
fstp dword ptr [edx + 4]
fld dword ptr [eax + 8]
fadd dword ptr [ecx + 8]
fstp dword ptr [edx + 8]
ret
.text ends
end
