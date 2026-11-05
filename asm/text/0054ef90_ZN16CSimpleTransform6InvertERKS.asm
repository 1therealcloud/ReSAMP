.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CSimpleTransform6InvertERKS_
.text segment byte public use32 'CODE'
_ZN16CSimpleTransform6InvertERKS_:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 0Ch]
fcos
fld dword ptr [eax + 0Ch]
fsin
fld st(1)
fmul dword ptr [eax]
fchs
fld st(1)
fmul dword ptr [eax + 4]
fsubp st(1), st(0)
fstp dword ptr [ecx]
fmul dword ptr [eax]
fxch st(1)
fmul dword ptr [eax + 4]
fsubp st(1), st(0)
fstp dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fchs
fstp dword ptr [ecx + 8]
fld dword ptr [eax + 0Ch]
fchs
fstp dword ptr [ecx + 0Ch]
ret 4
db 090h,090h,090h,090h
.text ends
end
