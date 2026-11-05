.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CQuaternion8MultiplyERKS_S1_
.text segment byte public use32 'CODE'
_ZN11CQuaternion8MultiplyERKS_S1_:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
fld dword ptr [edx + 8]
fmul dword ptr [eax + 4]
fld dword ptr [eax + 8]
fmul dword ptr [edx + 4]
fsubp st(1), st(0)
fstp dword ptr [ecx]
fld dword ptr [eax + 8]
fmul dword ptr [edx]
fld dword ptr [eax]
fmul dword ptr [edx + 8]
fsubp st(1), st(0)
fstp dword ptr [ecx + 4]
fld dword ptr [eax]
fmul dword ptr [edx + 4]
fld dword ptr [edx]
fmul dword ptr [eax + 4]
fsubp st(1), st(0)
fstp dword ptr [ecx + 8]
fld dword ptr [edx + 0Ch]
fmul dword ptr [eax]
fld dword ptr [eax + 0Ch]
fmul dword ptr [edx]
faddp st(1), st(0)
fadd dword ptr [ecx]
fstp dword ptr [ecx]
fld dword ptr [eax + 0Ch]
fmul dword ptr [edx + 4]
fld dword ptr [edx + 0Ch]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fadd dword ptr [ecx + 4]
fstp dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fmul dword ptr [edx + 0Ch]
fld dword ptr [eax + 0Ch]
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fadd dword ptr [ecx + 8]
fstp dword ptr [ecx + 8]
fld dword ptr [eax + 0Ch]
fmul dword ptr [edx + 0Ch]
fld dword ptr [eax]
fmul dword ptr [edx]
fld dword ptr [eax + 8]
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fld dword ptr [eax + 4]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fsubp st(1), st(0)
fstp dword ptr [ecx + 0Ch]
ret 8
.text ends
end
