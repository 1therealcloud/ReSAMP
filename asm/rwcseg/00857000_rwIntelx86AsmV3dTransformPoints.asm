.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwIntelx86AsmV3dTransformPoints
public loc_857013
_rwcseg segment byte public use32 'CODE'
__rwIntelx86AsmV3dTransformPoints:
push ebp
mov ebp, esp
push eax
push ebx
push ecx
push edx
mov ebx, dword ptr [ebp + 014h]
mov ecx, dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ebp + 8]
loc_857013:
fld dword ptr [eax]
fld dword ptr [ebx]
fmul st(0), st(1)
fld dword ptr [ebx + 4]
fmul st(0), st(2)
fld dword ptr [ebx + 8]
fmulp st(3), st(0)
fld dword ptr [eax + 4]
fld dword ptr [ebx + 010h]
fmul st(0), st(1)
faddp st(3), st(0)
fld dword ptr [ebx + 014h]
fmul st(0), st(1)
faddp st(2), st(0)
fld dword ptr [ebx + 018h]
fmulp st(1), st(0)
faddp st(3), st(0)
fld dword ptr [eax + 8]
fld dword ptr [ebx + 020h]
fmul st(0), st(1)
faddp st(3), st(0)
fld dword ptr [ebx + 030h]
faddp st(3), st(0)
fld dword ptr [ebx + 024h]
fmul st(0), st(1)
faddp st(2), st(0)
fld dword ptr [ebx + 034h]
faddp st(2), st(0)
fld dword ptr [ebx + 028h]
fmulp st(1), st(0)
faddp st(3), st(0)
fld dword ptr [ebx + 038h]
faddp st(3), st(0)
fxch st(1)
fstp dword ptr [edx]
fstp dword ptr [edx + 4]
fstp dword ptr [edx + 8]
add eax, 0Ch
add edx, 0Ch
dec ecx
jne short loc_857013
pop edx
pop ecx
pop ebx
pop eax
pop ebp
mov eax, dword ptr [esp + 8]
ret
_rwcseg ends
end
