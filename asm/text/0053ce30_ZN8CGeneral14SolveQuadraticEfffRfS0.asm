.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_858b90:byte
public _ZN8CGeneral14SolveQuadraticEfffRfS0_
public loc_53ce5a
.text segment byte public use32 'CODE'
_ZN8CGeneral14SolveQuadraticEfffRfS0_:
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
fld dword ptr [esp + 4]
fmul dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b90]
fsubp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_53ce5a
xor al, al
fstp st(0)
ret
loc_53ce5a:
fsqrt
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 4]
fld st(1)
fsub dword ptr [esp + 8]
fmul st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [eax]
mov al, 1
fld dword ptr [esp + 8]
fchs
fsub st(0), st(2)
fmul st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [ecx]
fstp st(0)
fstp st(0)
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
