.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern unk_858b88:byte
extern unk_858bfc:byte
public sub_413ac0
public loc_413c02
public loc_413cba
public loc_413d73
public loc_413e28
public loc_413ede
public loc_413f83
public loc_414024
public loc_414036
public loc_41403e
public loc_414070
public loc_414072
public loc_414078
public loc_4140d8
.text segment byte public use32 'CODE'
sub_413ac0:
sub esp, 028h
mov edx, dword ptr [esp + 038h]
movsx eax, word ptr [edx]
movsx ecx, word ptr [edx + 2]
mov dword ptr [esp + 038h], eax
movsx eax, word ptr [edx + 4]
fild dword ptr [esp + 038h]
mov dword ptr [esp + 038h], ecx
movsx ecx, word ptr [edx + 6]
fmul dword ptr ds:[unk_858bfc]
fild dword ptr [esp + 038h]
mov dword ptr [esp + 038h], eax
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 038h]
mov dword ptr [esp + 038h], ecx
mov ecx, dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 018h]
fmul dword ptr [ecx + 8]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 014h]
fmul dword ptr [ecx + 4]
fstp dword ptr [esp + 0Ch]
fld st(0)
fmul dword ptr [ecx]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [ecx + 018h]
fld dword ptr [esp + 014h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld st(1)
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fsub dword ptr [esp + 038h]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 0Ch]
fadd dword ptr [esp + 8]
fsub dword ptr [esp + 038h]
fmulp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
db 0Fh,08Ah,0F6h,04h,00h,00h ; jp 0x414070
fld dword ptr [ecx + 010h]
movzx eax, byte ptr [edx + 8]
cmp eax, 5
fsub dword ptr [ecx]
fld dword ptr [ecx + 014h]
push esi
fsub dword ptr [ecx + 4]
fld dword ptr [ecx + 018h]
fsub dword ptr [ecx + 8]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 030h]
fsub dword ptr [esp + 010h]
fsub dword ptr [esp + 0Ch]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 01Ch]
fld st(2)
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fld st(3)
fmul st(0), st(5)
faddp st(1), st(0)
fdivp st(1), st(0)
fstp dword ptr [esp + 03Ch]
fxch st(1)
fmul dword ptr [esp + 03Ch]
fstp dword ptr [esp + 014h]
fmul dword ptr [esp + 03Ch]
fstp st(1)
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 03Ch]
fld dword ptr [esp + 014h]
fadd dword ptr [ecx]
fstp dword ptr [esp + 014h]
fxch st(1)
fadd dword ptr [ecx + 4]
fstp dword ptr [esp + 018h]
fadd dword ptr [ecx + 8]
fstp dword ptr [esp + 01Ch]
db 0Fh,087h,03Bh,04h,00h,00h ; ja 0x414036
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4140d8]
dd offset loc_4140d8
loc_413c02:
mov eax, dword ptr [esp + 038h]
movzx ecx, word ptr [eax]
lea edx, [ecx + ecx*2]
mov ecx, dword ptr [esp + 034h]
movsx esi, word ptr [ecx + edx*2 + 2]
lea edx, [ecx + edx*2]
movsx edx, word ptr [edx + 4]
mov dword ptr [esp + 03Ch], esi
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], edx
movzx edx, word ptr [eax + 2]
movzx eax, word ptr [eax + 4]
fmul dword ptr ds:[unk_858b88]
fild dword ptr [esp + 03Ch]
lea edx, [edx + edx*2]
movsx esi, word ptr [ecx + edx*2 + 2]
fmul dword ptr ds:[unk_858b88]
lea edx, [ecx + edx*2]
movsx edx, word ptr [edx + 4]
mov dword ptr [esp + 03Ch], esi
lea eax, [eax + eax*2]
lea eax, [ecx + eax*2]
fild dword ptr [esp + 03Ch]
movsx ecx, word ptr [eax + 2]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 03Ch], edx
movsx edx, word ptr [eax + 4]
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 030h], edx
fstp dword ptr [esp + 8]
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], ecx
mov ecx, dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 4], ecx
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 03Ch]
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 030h]
jmp near ptr loc_41403e
loc_413cba:
mov eax, dword ptr [esp + 038h]
movzx ecx, word ptr [eax]
lea edx, [ecx + ecx*2]
mov ecx, dword ptr [esp + 034h]
movsx esi, word ptr [ecx + edx*2 + 2]
lea edx, [ecx + edx*2]
movsx edx, word ptr [edx + 4]
mov dword ptr [esp + 03Ch], esi
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], edx
movzx edx, word ptr [eax + 2]
movzx eax, word ptr [eax + 4]
fmul dword ptr ds:[unk_858b88]
fild dword ptr [esp + 03Ch]
lea edx, [edx + edx*2]
movsx esi, word ptr [ecx + edx*2 + 2]
fmul dword ptr ds:[unk_858b88]
lea edx, [ecx + edx*2]
movsx edx, word ptr [edx + 4]
mov dword ptr [esp + 03Ch], esi
mov dword ptr [esp + 030h], edx
lea eax, [eax + eax*2]
fild dword ptr [esp + 03Ch]
movsx edx, word ptr [ecx + eax*2 + 4]
fmul dword ptr ds:[unk_858b88]
lea eax, [ecx + eax*2]
movsx ecx, word ptr [eax + 2]
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 010h], ecx
fstp dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 01Ch]
fild dword ptr [esp + 030h]
mov dword ptr [esp + 0Ch], eax
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 4], ecx
fstp dword ptr [esp + 030h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 8]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 010h]
jmp near ptr loc_41403e
loc_413d73:
mov eax, dword ptr [esp + 038h]
movzx ecx, word ptr [eax]
lea edx, [ecx + ecx*2]
mov ecx, dword ptr [esp + 034h]
movsx esi, word ptr [ecx + edx*2 + 4]
lea edx, [ecx + edx*2]
movsx edx, word ptr [edx]
mov dword ptr [esp + 03Ch], esi
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], edx
movzx edx, word ptr [eax + 2]
movzx eax, word ptr [eax + 4]
fmul dword ptr ds:[unk_858b88]
fild dword ptr [esp + 03Ch]
lea edx, [edx + edx*2]
movsx esi, word ptr [ecx + edx*2 + 4]
fmul dword ptr ds:[unk_858b88]
lea edx, [ecx + edx*2]
movsx edx, word ptr [edx]
mov dword ptr [esp + 03Ch], esi
lea eax, [eax + eax*2]
lea eax, [ecx + eax*2]
fild dword ptr [esp + 03Ch]
movsx ecx, word ptr [eax + 4]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 03Ch], edx
movsx edx, word ptr [eax]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 030h], edx
fstp dword ptr [esp + 8]
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], ecx
mov ecx, dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 4], ecx
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 03Ch]
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 030h]
jmp near ptr loc_41403e
loc_413e28:
mov eax, dword ptr [esp + 038h]
movzx ecx, word ptr [eax]
lea edx, [ecx + ecx*2]
mov ecx, dword ptr [esp + 034h]
movsx esi, word ptr [ecx + edx*2 + 4]
lea edx, [ecx + edx*2]
movsx edx, word ptr [edx]
mov dword ptr [esp + 03Ch], esi
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], edx
movzx edx, word ptr [eax + 2]
movzx eax, word ptr [eax + 4]
fmul dword ptr ds:[unk_858b88]
fild dword ptr [esp + 03Ch]
lea edx, [edx + edx*2]
movsx esi, word ptr [ecx + edx*2 + 4]
fmul dword ptr ds:[unk_858b88]
lea edx, [ecx + edx*2]
movsx edx, word ptr [edx]
mov dword ptr [esp + 03Ch], esi
mov dword ptr [esp + 030h], edx
lea eax, [eax + eax*2]
fild dword ptr [esp + 03Ch]
movsx edx, word ptr [ecx + eax*2]
fmul dword ptr ds:[unk_858b88]
lea eax, [ecx + eax*2]
movsx ecx, word ptr [eax + 4]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 010h], ecx
fstp dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 014h]
fild dword ptr [esp + 030h]
mov dword ptr [esp + 0Ch], eax
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 4], ecx
fstp dword ptr [esp + 030h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 8]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 010h]
jmp near ptr loc_41403e
loc_413ede:
mov eax, dword ptr [esp + 038h]
movzx ecx, word ptr [eax]
lea edx, [ecx + ecx*2]
mov ecx, dword ptr [esp + 034h]
movsx esi, word ptr [ecx + edx*2]
lea edx, [ecx + edx*2]
movsx edx, word ptr [edx + 2]
mov dword ptr [esp + 03Ch], esi
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], edx
movzx edx, word ptr [eax + 2]
movzx eax, word ptr [eax + 4]
fmul dword ptr ds:[unk_858b88]
fild dword ptr [esp + 03Ch]
lea edx, [edx + edx*2]
movsx esi, word ptr [ecx + edx*2]
fmul dword ptr ds:[unk_858b88]
lea edx, [ecx + edx*2]
movsx edx, word ptr [edx + 2]
mov dword ptr [esp + 03Ch], esi
lea eax, [eax + eax*2]
lea eax, [ecx + eax*2]
fild dword ptr [esp + 03Ch]
movsx ecx, word ptr [eax]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 03Ch], edx
movsx edx, word ptr [eax + 2]
mov dword ptr [esp + 030h], edx
fstp dword ptr [esp + 8]
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], ecx
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 03Ch]
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 030h]
jmp near ptr loc_414024
loc_413f83:
mov eax, dword ptr [esp + 038h]
movzx ecx, word ptr [eax]
lea edx, [ecx + ecx*2]
mov ecx, dword ptr [esp + 034h]
movsx esi, word ptr [ecx + edx*2]
lea edx, [ecx + edx*2]
movsx edx, word ptr [edx + 2]
mov dword ptr [esp + 03Ch], esi
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], edx
movzx edx, word ptr [eax + 2]
movzx eax, word ptr [eax + 4]
fmul dword ptr ds:[unk_858b88]
fild dword ptr [esp + 03Ch]
lea edx, [edx + edx*2]
movsx esi, word ptr [ecx + edx*2]
fmul dword ptr ds:[unk_858b88]
lea edx, [ecx + edx*2]
movsx edx, word ptr [edx + 2]
mov dword ptr [esp + 03Ch], esi
mov dword ptr [esp + 030h], edx
lea eax, [eax + eax*2]
fild dword ptr [esp + 03Ch]
movsx edx, word ptr [ecx + eax*2 + 2]
fmul dword ptr ds:[unk_858b88]
lea eax, [ecx + eax*2]
movsx ecx, word ptr [eax]
mov dword ptr [esp + 010h], ecx
fstp dword ptr [esp + 03Ch]
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 030h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 8]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 010h]
loc_414024:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 4], ecx
jmp short loc_41403e
loc_414036:
fld dword ptr [esp + 03Ch]
fld dword ptr [esp + 03Ch]
loc_41403e:
fld dword ptr [esp + 4]
pop esi
fsub st(0), st(1)
fld dword ptr [esp + 8]
fsub st(0), st(3)
fld dword ptr [esp + 038h]
fsub st(0), st(4)
fmul st(0), st(2)
fld dword ptr [esp + 02Ch]
fsub st(0), st(4)
fmul st(0), st(2)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_414078
fstp st(0)
fstp st(0)
fstp st(0)
loc_414070:
fstp st(0)
loc_414072:
xor al, al
add esp, 028h
ret
loc_414078:
fld dword ptr [esp + 4]
fsub st(0), st(4)
fmul st(0), st(2)
fld dword ptr [esp + 0Ch]
fsub st(0), st(4)
fmul st(0), st(2)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_414072
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsub dword ptr [esp + 02Ch]
fld dword ptr [esp + 4]
fsub dword ptr [esp + 038h]
fmulp st(1), st(0)
fld dword ptr [esp + 8]
fsub dword ptr [esp + 038h]
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 02Ch]
fmulp st(1), st(0)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_414072
mov al, 1
add esp, 028h
ret
loc_4140d8:
dd offset loc_413c02
dd offset loc_413cba
dd offset loc_413d73
dd offset loc_413e28
dd offset loc_413ede
dd offset loc_413f83
.text ends
end
