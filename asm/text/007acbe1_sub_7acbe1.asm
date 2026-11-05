.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7acbe1
.text segment byte public use32 'CODE'
sub_7acbe1:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 4]
fld dword ptr [eax]
fmul dword ptr [edx]
fld dword ptr [eax]
fmul dword ptr [edx + 4]
fld dword ptr [eax]
fmul dword ptr [edx + 8]
fxch st(2)
fld dword ptr [eax + 4]
fmul dword ptr [edx + 010h]
fld dword ptr [eax + 4]
fmul dword ptr [edx + 014h]
fld dword ptr [eax + 4]
fmul dword ptr [edx + 018h]
fxch st(2)
faddp st(3), st(0)
faddp st(3), st(0)
faddp st(3), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [edx + 020h]
fld dword ptr [eax + 8]
fmul dword ptr [edx + 024h]
fld dword ptr [eax + 8]
fmul dword ptr [edx + 028h]
fxch st(2)
faddp st(3), st(0)
faddp st(3), st(0)
faddp st(3), st(0)
fstp dword ptr [ecx]
fstp dword ptr [ecx + 4]
fstp dword ptr [ecx + 8]
mov eax, dword ptr [esp + 4]
ret 0Ch
.text ends
end
