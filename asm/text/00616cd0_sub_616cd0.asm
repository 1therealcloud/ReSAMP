.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern fOne:byte
extern unk_858ca0:byte
public sub_616cd0
public loc_616e13
public loc_616e22
.text segment byte public use32 'CODE'
sub_616cd0:
sub esp, 070h
push esi
mov esi, ecx
fld dword ptr [esi + 014h]
push edi
fld dword ptr [esi + 010h]
fld dword ptr [esi + 018h]
fld dword ptr [esi + 01Ch]
fld st(2)
fmul st(0), st(3)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fdivr dword ptr ds:[unk_858ca0]
fstp st(4)
fstp st(0)
fstp st(0)
fstp st(0)
fld st(0)
fmul dword ptr [esi + 010h]
fld st(1)
fmul dword ptr [esi + 014h]
fstp dword ptr [esp + 024h]
fxch st(1)
fmul dword ptr [esi + 018h]
fld st(1)
fmul dword ptr [esi + 01Ch]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 024h]
fmul dword ptr [esi + 01Ch]
fstp dword ptr [esp + 0Ch]
fld st(0)
fmul dword ptr [esi + 01Ch]
fstp dword ptr [esp + 010h]
fld st(1)
fmul dword ptr [esi + 010h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 024h]
fmul dword ptr [esi + 014h]
fstp dword ptr [esp + 018h]
fld st(0)
fmul dword ptr [esi + 018h]
fstp dword ptr [esp + 01Ch]
fmul dword ptr [esi + 014h]
fstp dword ptr [esp + 02Ch]
fmul dword ptr [esi + 018h]
fld dword ptr [esp + 024h]
fmul dword ptr [esi + 010h]
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 018h]
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 010h]
fadd st(0), st(1)
fstp dword ptr [esp + 03Ch]
fld st(1)
fsub dword ptr [esp + 0Ch]
fstp dword ptr [esp + 040h]
fsub dword ptr [esp + 010h]
lea eax, [esi + 020h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
fstp dword ptr [esp + 048h]
mov eax, dword ptr [eax + 8]
fld dword ptr [esp + 01Ch]
mov dword ptr [esp + 068h], ecx
fadd dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [esp + 06Ch], edx
push ecx
fsubr dword ptr ds:[fOne]
lea edx, [esp + 03Ch]
push edx
fstp dword ptr [esp + 054h]
lea edi, [esi + 03Ch]
fld dword ptr [esp + 034h]
push edi
fadd dword ptr [esp + 014h]
mov dword ptr [esp + 050h], 3
mov dword ptr [esp + 07Ch], eax
fstp dword ptr [esp + 05Ch]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 064h]
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 020h]
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 06Ch]
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov esi, dword ptr [esi + 030h]
add esp, 0Ch
test esi, esi
je short loc_616e22
loc_616e13:
push edi
mov ecx, esi
call near ptr sub_616cd0
mov esi, dword ptr [esi + 4]
test esi, esi
jne short loc_616e13
loc_616e22:
pop edi
pop esi
add esp, 070h
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
