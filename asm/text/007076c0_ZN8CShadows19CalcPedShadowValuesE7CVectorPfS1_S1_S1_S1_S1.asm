.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858b8c:byte
public _ZN8CShadows19CalcPedShadowValuesE7CVectorPfS1_S1_S1_S1_S1_
.text segment byte public use32 'CODE'
_ZN8CShadows19CalcPedShadowValuesE7CVectorPfS1_S1_S1_S1_S1_:
mov eax, dword ptr [esp + 010h]
fld dword ptr [esp + 4]
fchs
mov ecx, dword ptr [esp + 014h]
fld st(0)
mov edx, dword ptr [esp + 018h]
fstp dword ptr [eax]
push ebx
fld dword ptr [esp + 0Ch]
mov ebx, dword ptr [esp + 028h]
fchs
push esi
fld st(0)
mov esi, dword ptr [esp + 024h]
fstp dword ptr [ecx]
push edi
fld dword ptr [eax]
mov edi, dword ptr [esp + 02Ch]
fld st(0)
fmulp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fld dword ptr ds:[fOne]
fdiv st(0), st(1)
fxch st(1)
fadd dword ptr ds:[fOne]
fmul st(0), st(1)
fld st(0)
fmul dword ptr [eax]
fstp dword ptr [eax]
fmul dword ptr [ecx]
fstp dword ptr [ecx]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fchs
fstp dword ptr [edx]
fmul dword ptr [esp + 010h]
fstp dword ptr [esi]
fxch st(1)
fstp dword ptr [edi]
fstp dword ptr [ebx]
fld dword ptr [eax]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [eax]
fld dword ptr [ecx]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [ecx]
fld dword ptr [edx]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [edx]
fld dword ptr [esi]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esi]
fld dword ptr [edi]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [edi]
pop edi
fld dword ptr [ebx]
pop esi
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [ebx]
pop ebx
ret
db 090h
.text ends
end
