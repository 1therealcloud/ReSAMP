.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern sub_43c710:near
extern sub_44db00:near
extern unk_858c48:byte
extern unk_858c4c:byte
extern unk_858c50:byte
extern unk_858c54:byte
extern unk_858c58:byte
extern unk_96f854:byte
extern unk_96f974:byte
public sub_41b980
public loc_41b9a0
public loc_41b9ba
public loc_41bc55
public loc_41bc67
public loc_41bc68
.text segment byte public use32 'CODE'
sub_41b980:
fld dword ptr [esp + 4]
sub esp, 030h
fcom dword ptr ds:[unk_858c58]
push ebx
push esi
mov esi, ecx
fnstsw ax
test ah, 041h
je short loc_41b9a0
fstp st(0)
fld dword ptr ds:[unk_858c58]
loc_41b9a0:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, dword ptr [esi + 0Ch]
test eax, eax
mov dword ptr [esp + 03Ch], eax
fild dword ptr [esp + 03Ch]
jge short loc_41b9ba
fadd dword ptr ds:[unk_858c54]
loc_41b9ba:
fidiv dword ptr [esi + 010h]
mov cx, word ptr [esi + 014h]
movzx edx, cx
shr edx, 0Ah
fstp dword ptr [esp + 01Ch]
fstp dword ptr [esi + 038h]
mov eax, dword ptr [edx*4 + unk_96f854]
test eax, eax
je near ptr loc_41bc68
mov dx, word ptr [esi + 016h]
movzx eax, dx
shr eax, 0Ah
push edi
mov edi, dword ptr [eax*4 + unk_96f854]
test edi, edi
je near ptr loc_41bc67
movzx eax, cx
mov edi, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edi, 0Ah
add eax, dword ptr [edi*4 + unk_96f974]
mov edi, eax
movzx eax, dx
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edx, 0Ah
mov ebx, dword ptr [edx*4 + unk_96f974]
movsx edx, byte ptr [edi + 8]
add eax, ebx
mov ebx, eax
movsx eax, byte ptr [esi + 025h]
mov dword ptr [esp + 040h], eax
movsx eax, byte ptr [edi + 9]
fild dword ptr [esp + 040h]
mov dword ptr [esp + 040h], edx
movsx edx, byte ptr [esi + 026h]
fild dword ptr [esp + 040h]
mov dword ptr [esp + 040h], eax
movsx eax, byte ptr [ebx + 8]
fmul dword ptr ds:[unk_858c58]
movzx ecx, cx
fmul st(0), st(1)
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 040h]
mov dword ptr [esp + 040h], edx
movsx edx, byte ptr [ebx + 9]
fmul dword ptr ds:[unk_858c58]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fstp st(0)
fild dword ptr [esp + 040h]
mov dword ptr [esp + 040h], eax
fild dword ptr [esp + 040h]
mov dword ptr [esp + 040h], edx
mov eax, ecx
and ecx, 03FFh
fmul dword ptr ds:[unk_858c58]
imul ecx, ecx, 0Eh
shr eax, 0Ah
mov edx, dword ptr [eax*4 + unk_96f974]
fmul st(0), st(1)
add ecx, edx
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858c58]
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
call near ptr sub_44db00
movsx ecx, byte ptr [esi + 027h]
mov dword ptr [esp + 040h], ecx
movzx ecx, word ptr [esi + 016h]
fiadd dword ptr [esp + 040h]
mov edx, ecx
and ecx, 03FFh
imul ecx, ecx, 0Eh
shr edx, 0Ah
fmul dword ptr ds:[unk_858c50]
mov eax, dword ptr [edx*4 + unk_96f974]
add ecx, eax
fstp dword ptr [esp + 040h]
call near ptr sub_44db00
movsx eax, byte ptr [esi + 028h]
movsx ecx, word ptr [ebx]
mov dword ptr [esp + 0Ch], eax
fiadd dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], ecx
fmul dword ptr ds:[unk_858c50]
fild dword ptr [esp + 0Ch]
movsx edx, word ptr [ebx + 2]
movsx eax, word ptr [edi]
fmul dword ptr ds:[unk_858c48]
fld st(1)
fmul dword ptr [esp + 010h]
movsx ecx, word ptr [edi + 2]
mov dword ptr [esp + 010h], edx
faddp st(1), st(0)
movsx edx, byte ptr [esi + 026h]
fstp dword ptr [esp + 024h]
sub esp, 010h
fild dword ptr [esp + 020h]
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 048h], 0
fmul dword ptr ds:[unk_858c48]
fxch st(1)
fmul dword ptr [esp + 024h]
mov dword ptr [esp + 024h], eax
movsx eax, byte ptr [esi + 025h]
fsubp st(1), st(0)
fstp dword ptr [esp + 038h]
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c48]
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 028h]
mov dword ptr [esp + 028h], ecx
movsx ecx, byte ptr [ebx + 9]
faddp st(1), st(0)
fstp dword ptr [esp + 040h]
fild dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858c48]
fld dword ptr [esp + 050h]
mov dword ptr [esp + 050h], edx
fmul dword ptr [esp + 02Ch]
movsx edx, byte ptr [ebx + 8]
fsubp st(1), st(0)
fstp dword ptr [esp + 044h]
fild dword ptr [esp + 050h]
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
movsx eax, byte ptr [edi + 9]
mov dword ptr [esp + 050h], ecx
movsx ecx, byte ptr [edi + 8]
fild dword ptr [esp + 050h]
mov dword ptr [esp + 050h], edx
lea edx, [esp + 034h]
fmul dword ptr ds:[unk_858c58]
fmul st(0), st(2)
fstp dword ptr [esp + 0Ch]
fild dword ptr [esp + 050h]
mov dword ptr [esp + 050h], eax
lea eax, [esp + 040h]
fmul dword ptr ds:[unk_858c58]
fmul st(0), st(2)
fstp dword ptr [esp + 8]
fild dword ptr [esp + 050h]
mov dword ptr [esp + 050h], ecx
fmul dword ptr ds:[unk_858c58]
fmul st(0), st(1)
fstp dword ptr [esp + 4]
fild dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858c58]
fmul st(0), st(1)
fstp dword ptr [esp]
push edx
push eax
fstp st(0)
fstp st(0)
call near ptr sub_43c710
add esp, 018h
fld dword ptr ds:[unk_858c4c]
fdiv dword ptr [esi + 038h]
fmulp st(1), st(0)
call near ptr __ftol2
mov dword ptr [esi + 010h], eax
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test ecx, ecx
mov dword ptr [esp + 040h], eax
jge short loc_41bc55
fadd dword ptr ds:[unk_858c54]
loc_41bc55:
fild dword ptr [esp + 040h]
fmul dword ptr [esp + 020h]
fsubp st(1), st(0)
call near ptr __ftol2
mov dword ptr [esi + 0Ch], eax
loc_41bc67:
pop edi
loc_41bc68:
pop esi
pop ebx
add esp, 030h
ret 4
.text ends
end
