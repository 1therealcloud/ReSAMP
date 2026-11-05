.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_8571c4
public loc_8571d9
_rwcseg segment byte public use32 'CODE'
sub_8571c4:
push eax
push edx
push ebx
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 018h]
push ecx
mov ecx, 3
loc_8571d9:
fld dword ptr [edx]
fmul dword ptr [ebx]
fld dword ptr [edx + 4]
fmul dword ptr [ebx + 010h]
fld dword ptr [edx + 8]
fmul dword ptr [ebx + 020h]
fld dword ptr [edx]
fxch st(1)
faddp st(2), st(0)
fmul dword ptr [ebx + 4]
fxch st(1)
faddp st(2), st(0)
fld dword ptr [edx + 4]
fmul dword ptr [ebx + 014h]
fld dword ptr [edx + 8]
fmul dword ptr [ebx + 024h]
fld dword ptr [edx]
fxch st(1)
faddp st(2), st(0)
fmul dword ptr [ebx + 8]
fxch st(1)
faddp st(2), st(0)
fld dword ptr [edx + 4]
fmul dword ptr [ebx + 018h]
fld dword ptr [edx + 8]
fmul dword ptr [ebx + 028h]
fxch st(4)
fstp dword ptr [eax]
faddp st(3), st(0)
fxch st(1)
fstp dword ptr [eax + 4]
faddp st(1), st(0)
lea edx, [edx + 010h]
dec ecx
fstp dword ptr [eax + 8]
lea eax, [eax + 010h]
jne short loc_8571d9
fld dword ptr [edx]
fmul dword ptr [ebx]
fld dword ptr [edx + 4]
fxch st(1)
fadd dword ptr [ebx + 030h]
fxch st(1)
fmul dword ptr [ebx + 010h]
fld dword ptr [edx + 8]
fmul dword ptr [ebx + 020h]
fld dword ptr [edx]
fxch st(1)
faddp st(2), st(0)
fmul dword ptr [ebx + 4]
fxch st(1)
faddp st(2), st(0)
fld dword ptr [edx + 4]
fxch st(1)
fadd dword ptr [ebx + 034h]
fxch st(1)
fmul dword ptr [ebx + 014h]
fld dword ptr [edx + 8]
fmul dword ptr [ebx + 024h]
fld dword ptr [edx]
fxch st(1)
faddp st(2), st(0)
fmul dword ptr [ebx + 8]
fxch st(1)
faddp st(2), st(0)
fld dword ptr [edx + 4]
fxch st(1)
fadd dword ptr [ebx + 038h]
fxch st(1)
fmul dword ptr [ebx + 018h]
fld dword ptr [edx + 8]
fmul dword ptr [ebx + 028h]
fxch st(4)
fstp dword ptr [eax]
faddp st(3), st(0)
fxch st(1)
fstp dword ptr [eax + 4]
faddp st(1), st(0)
fstp dword ptr [eax + 8]
pop ecx
pop ebx
pop edx
pop eax
ret
_rwcseg ends
end
