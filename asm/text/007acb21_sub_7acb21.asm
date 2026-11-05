.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7acb21
.text segment byte public use32 'CODE'
sub_7acb21:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 4]
fld dword ptr [eax]
fmul dword ptr [edx]
fld dword ptr [eax]
fmul dword ptr [edx + 4]
fxch st(1)
fld dword ptr [eax + 4]
fmul dword ptr [edx + 010h]
fld dword ptr [eax + 4]
fmul dword ptr [edx + 014h]
fxch st(1)
faddp st(2), st(0)
faddp st(2), st(0)
fstp dword ptr [ecx]
fstp dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
ret 0Ch
.text ends
end
