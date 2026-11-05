.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwSqrt:near
extern fOne:byte
extern unk_858b8c:byte
public _QuatFromYDiagDomMatrix
.text segment byte public use32 'CODE'
_QuatFromYDiagDomMatrix:
push esi
mov esi, dword ptr [esp + 0Ch]
fld dword ptr [esi + 028h]
fadd dword ptr [esi]
fsubr dword ptr [esi + 014h]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 0Ch]
push eax
call near ptr __rwSqrt
fld dword ptr ds:[unk_858b8c]
mov eax, dword ptr [esp + 0Ch]
add esp, 4
fmul st(0), st(1)
fstp dword ptr [eax + 4]
fdivr dword ptr ds:[unk_858b8c]
fld dword ptr [esi + 020h]
fsub dword ptr [esi + 8]
fmul st(0), st(1)
fstp dword ptr [eax + 0Ch]
fld dword ptr [esi + 024h]
fadd dword ptr [esi + 018h]
fmul st(0), st(1)
fstp dword ptr [eax + 8]
fld dword ptr [esi + 010h]
fadd dword ptr [esi + 4]
pop esi
fmul st(0), st(1)
fstp dword ptr [eax]
fstp st(0)
ret
db 090h,090h,090h
.text ends
end
