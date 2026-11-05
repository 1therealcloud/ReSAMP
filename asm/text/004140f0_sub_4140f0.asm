.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Add:near
extern CVector__Scale_0:near
extern CVector__Sub:near
extern fZero:byte
extern sub_411590:near
extern unk_858b88:byte
extern unk_858bfc:byte
public sub_4140f0
public loc_414242
public loc_4142f1
public loc_41439f
public loc_41444a
public loc_4144f5
public loc_414590
public loc_414626
public loc_414638
public loc_414640
public loc_414671
public loc_414673
public loc_41467d
public loc_4147af
public loc_4147c0
.text segment byte public use32 'CODE'
sub_4140f0:
sub esp, 044h
mov ecx, dword ptr [esp + 054h]
movsx eax, word ptr [ecx]
movsx edx, word ptr [ecx + 2]
mov dword ptr [esp + 054h], eax
movsx eax, word ptr [ecx + 4]
fild dword ptr [esp + 054h]
mov dword ptr [esp + 054h], edx
movsx edx, word ptr [ecx + 6]
fmul dword ptr ds:[unk_858bfc]
push ebx
fstp dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 04Ch]
fild dword ptr [esp + 058h]
mov dword ptr [esp + 058h], eax
push ebp
push esi
fmul dword ptr ds:[unk_858bfc]
push edi
fstp dword ptr [esp + 034h]
fild dword ptr [esp + 064h]
mov dword ptr [esp + 064h], edx
lea edx, [ebx + 010h]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [esp + 038h]
fild dword ptr [esp + 064h]
fmul dword ptr ds:[unk_858b88]
fld dword ptr [esp + 038h]
fmul dword ptr [ebx + 8]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 034h]
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 030h]
fmul dword ptr [ebx]
fstp dword ptr [esp + 064h]
fld dword ptr [esp + 038h]
fmul dword ptr [edx + 8]
fld dword ptr [esp + 034h]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 030h]
fmul dword ptr [edx]
faddp st(1), st(0)
fsub st(0), st(1)
fld dword ptr [esp + 064h]
fadd dword ptr [esp + 058h]
fadd dword ptr [esp + 020h]
fsub st(0), st(2)
fmulp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
db 0Fh,08Ah,0C1h,04h,00h,00h ; jp 0x414671
fld dword ptr [edx]
movzx eax, byte ptr [ecx + 8]
cmp eax, 5
fsub dword ptr [ebx]
fld dword ptr [edx + 4]
mov esi, dword ptr [esp + 060h]
fsub dword ptr [ebx + 4]
mov edi, dword ptr [esp + 05Ch]
fld dword ptr [edx + 8]
fsub dword ptr [ebx + 8]
fstp dword ptr [esp + 02Ch]
fxch st(2)
fsub dword ptr [esp + 064h]
fsub dword ptr [esp + 058h]
fsub dword ptr [esp + 020h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 038h]
fld st(3)
fmul dword ptr [esp + 034h]
faddp st(1), st(0)
fld st(2)
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
fdivp st(1), st(0)
fstp dword ptr [esp + 020h]
fld st(0)
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + 03Ch]
fxch st(1)
fmul dword ptr [esp + 020h]
fxch st(1)
fstp st(0)
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 03Ch]
fadd dword ptr [ebx]
fstp dword ptr [esp + 024h]
fxch st(1)
fadd dword ptr [ebx + 4]
fstp dword ptr [esp + 028h]
fadd dword ptr [ebx + 8]
fstp dword ptr [esp + 02Ch]
db 0Fh,087h,0FDh,03h,00h,00h ; ja 0x414638
db 0FFh,024h,085h,0C0h,047h,041h,00h ; jmp dword ptr [eax*4 + 0x4147c0]
loc_414242:
movzx eax, word ptr [esi]
lea eax, [eax + eax*2]
movsx ecx, word ptr [edi + eax*2 + 2]
lea eax, [edi + eax*2]
movsx eax, word ptr [eax + 4]
mov dword ptr [esp + 064h], ecx
fild dword ptr [esp + 064h]
mov dword ptr [esp + 064h], eax
movzx eax, word ptr [esi + 2]
lea ecx, [eax + eax*2]
fmul dword ptr ds:[unk_858b88]
lea eax, [edi + ecx*2]
movsx ecx, word ptr [eax + 2]
fild dword ptr [esp + 064h]
fmul dword ptr ds:[unk_858b88]
movsx eax, word ptr [eax + 4]
mov dword ptr [esp + 064h], ecx
fild dword ptr [esp + 064h]
mov dword ptr [esp + 064h], eax
movzx eax, word ptr [esi + 4]
lea ecx, [eax + eax*2]
fmul dword ptr ds:[unk_858b88]
lea eax, [edi + ecx*2]
movsx ecx, word ptr [eax + 2]
movsx eax, word ptr [eax + 4]
mov dword ptr [esp + 058h], eax
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 02Ch]
fild dword ptr [esp + 064h]
mov dword ptr [esp + 064h], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 018h], ecx
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 010h], eax
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 064h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 064h]
fild dword ptr [esp + 058h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 058h]
jmp near ptr loc_414640
loc_4142f1:
movzx eax, word ptr [esi]
lea ecx, [eax + eax*2]
lea eax, [edi + ecx*2]
movsx ecx, word ptr [eax + 2]
movsx eax, word ptr [eax + 4]
mov dword ptr [esp + 064h], ecx
fild dword ptr [esp + 064h]
mov dword ptr [esp + 064h], eax
movzx eax, word ptr [esi + 2]
lea ecx, [eax + eax*2]
fmul dword ptr ds:[unk_858b88]
lea eax, [edi + ecx*2]
movsx ecx, word ptr [eax + 2]
fild dword ptr [esp + 064h]
fmul dword ptr ds:[unk_858b88]
movsx eax, word ptr [eax + 4]
mov dword ptr [esp + 064h], ecx
mov dword ptr [esp + 058h], eax
movzx eax, word ptr [esi + 4]
fild dword ptr [esp + 064h]
lea ecx, [eax + eax*2]
fmul dword ptr ds:[unk_858b88]
lea eax, [edi + ecx*2]
movsx ecx, word ptr [eax + 2]
movsx eax, word ptr [eax + 4]
mov dword ptr [esp + 01Ch], ecx
fstp dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 028h]
fild dword ptr [esp + 058h]
mov dword ptr [esp + 018h], ecx
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 058h]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esp + 010h], eax
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 01Ch]
jmp near ptr loc_414640
loc_41439f:
movzx eax, word ptr [esi]
lea ecx, [eax + eax*2]
lea eax, [edi + ecx*2]
movsx ecx, word ptr [eax + 4]
movsx eax, word ptr [eax]
mov dword ptr [esp + 064h], ecx
fild dword ptr [esp + 064h]
mov dword ptr [esp + 064h], eax
movzx eax, word ptr [esi + 2]
lea ecx, [eax + eax*2]
fmul dword ptr ds:[unk_858b88]
lea eax, [edi + ecx*2]
movsx ecx, word ptr [eax + 4]
fild dword ptr [esp + 064h]
fmul dword ptr ds:[unk_858b88]
movsx eax, word ptr [eax]
mov dword ptr [esp + 064h], ecx
fild dword ptr [esp + 064h]
mov dword ptr [esp + 064h], eax
movzx eax, word ptr [esi + 4]
lea ecx, [eax + eax*2]
fmul dword ptr ds:[unk_858b88]
lea eax, [edi + ecx*2]
movsx ecx, word ptr [eax + 4]
movsx eax, word ptr [eax]
mov dword ptr [esp + 058h], eax
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 024h]
fild dword ptr [esp + 064h]
mov dword ptr [esp + 064h], ecx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 018h], ecx
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 010h], eax
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 064h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 064h]
fild dword ptr [esp + 058h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 058h]
jmp near ptr loc_414640
loc_41444a:
movzx eax, word ptr [esi]
lea ecx, [eax + eax*2]
lea eax, [edi + ecx*2]
movsx ecx, word ptr [eax + 4]
movsx eax, word ptr [eax]
mov dword ptr [esp + 064h], ecx
fild dword ptr [esp + 064h]
mov dword ptr [esp + 064h], eax
movzx eax, word ptr [esi + 2]
lea ecx, [eax + eax*2]
fmul dword ptr ds:[unk_858b88]
lea eax, [edi + ecx*2]
movsx ecx, word ptr [eax + 4]
fild dword ptr [esp + 064h]
fmul dword ptr ds:[unk_858b88]
movsx eax, word ptr [eax]
mov dword ptr [esp + 064h], ecx
mov dword ptr [esp + 058h], eax
movzx eax, word ptr [esi + 4]
fild dword ptr [esp + 064h]
lea ecx, [eax + eax*2]
fmul dword ptr ds:[unk_858b88]
lea eax, [edi + ecx*2]
movsx ecx, word ptr [eax + 4]
movsx eax, word ptr [eax]
mov dword ptr [esp + 01Ch], ecx
fstp dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 02Ch]
fild dword ptr [esp + 058h]
mov dword ptr [esp + 018h], ecx
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 058h]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 010h], eax
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 01Ch]
jmp near ptr loc_414640
loc_4144f5:
movzx eax, word ptr [esi]
lea ecx, [eax + eax*2]
lea eax, [edi + ecx*2]
movsx ecx, word ptr [eax]
movsx eax, word ptr [eax + 2]
mov dword ptr [esp + 064h], ecx
fild dword ptr [esp + 064h]
mov dword ptr [esp + 064h], eax
movzx eax, word ptr [esi + 2]
lea ecx, [eax + eax*2]
fmul dword ptr ds:[unk_858b88]
lea eax, [edi + ecx*2]
movsx ecx, word ptr [eax]
fild dword ptr [esp + 064h]
fmul dword ptr ds:[unk_858b88]
movsx eax, word ptr [eax + 2]
mov dword ptr [esp + 064h], ecx
fild dword ptr [esp + 064h]
mov dword ptr [esp + 064h], eax
movzx eax, word ptr [esi + 4]
lea ecx, [eax + eax*2]
fmul dword ptr ds:[unk_858b88]
lea eax, [edi + ecx*2]
movsx ecx, word ptr [eax]
movsx eax, word ptr [eax + 2]
mov dword ptr [esp + 058h], eax
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 064h]
mov dword ptr [esp + 064h], ecx
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 064h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 064h]
fild dword ptr [esp + 058h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 058h]
jmp near ptr loc_414626
loc_414590:
movzx eax, word ptr [esi]
lea ecx, [eax + eax*2]
lea eax, [edi + ecx*2]
movsx ecx, word ptr [eax]
movsx eax, word ptr [eax + 2]
mov dword ptr [esp + 064h], ecx
fild dword ptr [esp + 064h]
mov dword ptr [esp + 064h], eax
movzx eax, word ptr [esi + 2]
lea ecx, [eax + eax*2]
fmul dword ptr ds:[unk_858b88]
lea eax, [edi + ecx*2]
movsx ecx, word ptr [eax]
fild dword ptr [esp + 064h]
fmul dword ptr ds:[unk_858b88]
movsx eax, word ptr [eax + 2]
mov dword ptr [esp + 064h], ecx
mov dword ptr [esp + 058h], eax
movzx eax, word ptr [esi + 4]
fild dword ptr [esp + 064h]
lea ecx, [eax + eax*2]
fmul dword ptr ds:[unk_858b88]
lea eax, [edi + ecx*2]
movsx ecx, word ptr [eax]
movsx eax, word ptr [eax + 2]
mov dword ptr [esp + 01Ch], ecx
fstp dword ptr [esp + 064h]
fild dword ptr [esp + 058h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 058h]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], eax
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 01Ch]
loc_414626:
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 028h]
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 010h], eax
jmp short loc_414640
loc_414638:
fld dword ptr [esp + 064h]
fld dword ptr [esp + 064h]
loc_414640:
fld dword ptr [esp + 010h]
fsub st(0), st(1)
fld dword ptr [esp + 018h]
fsub st(0), st(3)
fld dword ptr [esp + 064h]
fsub st(0), st(4)
fmul st(0), st(2)
fld dword ptr [esp + 058h]
fsub st(0), st(4)
fmul st(0), st(2)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_41467d
fstp st(0)
fstp st(0)
fstp st(0)
loc_414671:
fstp st(0)
loc_414673:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 044h
ret
loc_41467d:
fld dword ptr [esp + 014h]
fsub st(0), st(4)
fmul st(0), st(2)
fld dword ptr [esp + 01Ch]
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
je short loc_414673
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 058h]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 064h]
fmulp st(1), st(0)
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 064h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 058h]
fmulp st(1), st(0)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_414673
fld dword ptr [esp + 020h]
mov ebp, dword ptr [esp + 06Ch]
fcomp dword ptr [ebp]
fnstsw ax
test ah, 5
jp short loc_414673
mov ecx, dword ptr [esp + 020h]
push ecx
push ebx
push edx
lea edx, [esp + 048h]
push edx
call near ptr CVector__Sub
add esp, 0Ch
push eax
lea eax, [esp + 02Ch]
push eax
call near ptr CVector__Scale_0
push eax
lea ecx, [esp + 058h]
push ebx
push ecx
call near ptr CVector__Add
mov ebx, dword ptr [eax]
mov ecx, dword ptr [esp + 080h]
mov edx, ecx
mov dword ptr [edx], ebx
mov ebx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ebx
mov eax, dword ptr [eax + 8]
mov ebx, dword ptr [esp + 088h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 048h]
lea edx, [ecx + 010h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 050h]
mov dword ptr [edx + 8], eax
mov dl, byte ptr [esi + 6]
xor eax, eax
mov byte ptr [ecx + 023h], dl
mov byte ptr [ecx + 024h], al
mov dl, byte ptr [esi + 7]
add esp, 018h
cmp ebx, eax
mov byte ptr [ecx + 025h], dl
mov byte ptr [ecx + 020h], al
mov byte ptr [ecx + 021h], al
je short loc_4147af
movzx eax, word ptr [esi]
lea eax, [eax + eax*2]
lea ecx, [edi + eax*2]
push ecx
push ebx
call near ptr sub_411590
movzx eax, word ptr [esi + 2]
lea edx, [eax + eax*2]
lea eax, [edi + edx*2]
push eax
lea ecx, [ebx + 0Ch]
push ecx
call near ptr sub_411590
movzx eax, word ptr [esi + 4]
lea edx, [eax + eax*2]
lea eax, [edi + edx*2]
push eax
lea ecx, [ebx + 018h]
push ecx
call near ptr sub_411590
mov byte ptr [ebx + 024h], 1
movzx edx, byte ptr [esi + 7]
add esp, 018h
mov dword ptr [ebx + 028h], edx
loc_4147af:
mov eax, dword ptr [esp + 020h]
pop edi
pop esi
mov dword ptr [ebp], eax
pop ebp
mov al, 1
pop ebx
add esp, 044h
ret
loc_4147c0:
dd offset loc_414242
db 0F1h,042h,041h,00h,09Fh,043h,041h,00h,04Ah,044h,041h,00h,0F5h,044h,041h,00h
db 090h,045h,041h,00h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
