.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7acc40
.text segment byte public use32 'CODE'
sub_7acc40:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 4]
fld dword ptr [eax]
fmul dword ptr [edx]
fld dword ptr [eax]
fmul dword ptr [edx + 8]
fld dword ptr [eax]
fmul dword ptr [edx + 4]
fld dword ptr [eax]
fmul dword ptr [edx + 0Ch]
fxch st(3)
fld dword ptr [eax + 4]
fmul dword ptr [edx + 010h]
fld dword ptr [eax + 4]
fmul dword ptr [edx + 018h]
fld dword ptr [eax + 4]
fmul dword ptr [edx + 014h]
fld dword ptr [eax + 4]
fmul dword ptr [edx + 01Ch]
fxch st(3)
faddp st(4), st(0)
faddp st(4), st(0)
faddp st(4), st(0)
faddp st(4), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [edx + 020h]
fld dword ptr [eax + 8]
fmul dword ptr [edx + 028h]
fld dword ptr [eax + 8]
fmul dword ptr [edx + 024h]
fld dword ptr [eax + 8]
fmul dword ptr [edx + 02Ch]
fxch st(3)
faddp st(4), st(0)
faddp st(4), st(0)
faddp st(4), st(0)
faddp st(4), st(0)
fld dword ptr [eax + 0Ch]
fmul dword ptr [edx + 030h]
fld dword ptr [eax + 0Ch]
fmul dword ptr [edx + 038h]
fld dword ptr [eax + 0Ch]
fmul dword ptr [edx + 034h]
fld dword ptr [eax + 0Ch]
fmul dword ptr [edx + 03Ch]
fxch st(3)
faddp st(4), st(0)
faddp st(4), st(0)
faddp st(4), st(0)
faddp st(4), st(0)
fstp dword ptr [ecx]
fstp dword ptr [ecx + 4]
fstp dword ptr [ecx + 8]
fstp dword ptr [ecx + 0Ch]
mov eax, dword ptr [esp + 4]
ret 0Ch
.text ends
end
