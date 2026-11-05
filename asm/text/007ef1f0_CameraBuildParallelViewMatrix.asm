.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwMatrixOptimize:near
extern unk_858b8c:byte
extern unk_858f40:byte
public _CameraBuildParallelViewMatrix
.text segment byte public use32 'CODE'
_CameraBuildParallelViewMatrix:
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 014h]
fld dword ptr [esi + 070h]
mov eax, dword ptr [esi + 4]
lea ecx, [esi + 020h]
fmul dword ptr ds:[unk_858f40]
add eax, 050h
fld st(0)
fmul dword ptr [eax]
fld dword ptr [eax + 4]
fmul st(0), st(2)
fstp dword ptr [esp + 8]
fld dword ptr [eax + 8]
fmul st(0), st(2)
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi + 078h]
fmul st(0), st(2)
fchs
fstp dword ptr [esp + 014h]
fld dword ptr [eax + 020h]
fmul dword ptr [esp + 014h]
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [eax + 024h]
fmul dword ptr [esp + 014h]
fadd dword ptr [esp + 8]
fld dword ptr [eax + 028h]
fmul dword ptr [esp + 014h]
fadd dword ptr [esp + 0Ch]
fld st(2)
fstp dword ptr [ecx]
fld st(1)
fstp dword ptr [ecx + 010h]
fst dword ptr [ecx + 020h]
fld dword ptr [eax + 030h]
fmul st(0), st(3)
fld dword ptr [eax + 034h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [eax + 038h]
fmul st(0), st(2)
faddp st(1), st(0)
fadd dword ptr [esp + 014h]
fsubr dword ptr ds:[unk_858b8c]
fstp dword ptr [ecx + 030h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esi + 074h]
fmul dword ptr ds:[unk_858f40]
fld dword ptr [eax + 010h]
fmul st(0), st(1)
fld dword ptr [eax + 014h]
fmul st(0), st(2)
fstp dword ptr [esp + 8]
fld dword ptr [eax + 018h]
fmul st(0), st(2)
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi + 07Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 014h]
fld dword ptr [eax + 020h]
fmul dword ptr [esp + 014h]
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [eax + 024h]
fmul dword ptr [esp + 014h]
fadd dword ptr [esp + 8]
fld dword ptr [eax + 028h]
fmul dword ptr [esp + 014h]
fadd dword ptr [esp + 0Ch]
fld st(2)
fstp dword ptr [ecx + 4]
fld st(1)
fstp dword ptr [ecx + 014h]
fst dword ptr [ecx + 024h]
fld dword ptr [eax + 030h]
fmul st(0), st(3)
fld dword ptr [eax + 034h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [eax + 038h]
fmul st(0), st(2)
faddp st(1), st(0)
fadd dword ptr [esp + 014h]
fsubr dword ptr ds:[unk_858b8c]
fstp dword ptr [ecx + 034h]
mov edx, dword ptr [eax + 020h]
fstp st(0)
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax + 024h]
fstp st(0)
mov dword ptr [ecx + 018h], edx
mov edx, dword ptr [eax + 028h]
fstp st(0)
mov dword ptr [ecx + 028h], edx
push 0
fld dword ptr [eax + 030h]
fmul dword ptr [eax + 020h]
push ecx
fld dword ptr [eax + 024h]
fmul dword ptr [eax + 034h]
faddp st(1), st(0)
fld dword ptr [eax + 038h]
fmul dword ptr [eax + 028h]
faddp st(1), st(0)
fchs
fstp dword ptr [ecx + 038h]
call near ptr _RwMatrixOptimize
add esp, 8
mov eax, esi
pop esi
add esp, 0Ch
ret
db 090h,090h
.text ends
end
