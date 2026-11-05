.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7cb828
public loc_7cb8a1
.text segment byte public use32 'CODE'
sub_7cb828:
fld dword ptr [edx]
fld dword ptr [ebx]
fmul st(0), st(1)
fld dword ptr [ebx + 4]
fmul st(0), st(2)
fld dword ptr [ebx + 8]
fmulp st(3), st(0)
fld dword ptr [edx + 4]
fld dword ptr [ebx + 010h]
fmul st(0), st(1)
faddp st(3), st(0)
fld dword ptr [ebx + 014h]
fmul st(0), st(1)
faddp st(2), st(0)
fld dword ptr [ebx + 018h]
fmulp st(1), st(0)
faddp st(3), st(0)
fld dword ptr [edx + 8]
fld dword ptr [ebx + 020h]
fmul st(0), st(1)
faddp st(3), st(0)
fld dword ptr [ebx + 030h]
faddp st(3), st(0)
fld dword ptr [ebx + 024h]
fmul st(0), st(1)
fld dword ptr [edi]
fmulp st(4), st(0)
faddp st(2), st(0)
fld dword ptr [ebx + 034h]
faddp st(2), st(0)
fld dword ptr [ebx + 028h]
fmulp st(1), st(0)
fld dword ptr [edi]
fmulp st(2), st(0)
faddp st(3), st(0)
fld dword ptr [ebx + 038h]
faddp st(3), st(0)
cmp esi, 0
jne short loc_7cb8a1
fld dword ptr [eax]
faddp st(2), st(0)
fld dword ptr [edi]
fmulp st(3), st(0)
fld dword ptr [eax + 4]
faddp st(1), st(0)
fxch st(1)
fstp dword ptr [eax]
fld dword ptr [eax + 8]
faddp st(2), st(0)
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 8]
ret
loc_7cb8a1:
fxch st(1)
fstp dword ptr [eax]
fld dword ptr [edi]
fmulp st(2), st(0)
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 8]
ret
.text ends
end
