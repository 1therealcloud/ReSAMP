.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AmbientLightColourForFrame:byte
extern _ZN12CPostEffects16IsVisionFXActiveEv:near
extern _Znwj:near
extern __ftol2:near
extern _rand:near
extern sniperZoomValue:byte
extern unk_858b14:byte
extern unk_866e64:byte
extern unk_8d0a04:byte
extern unk_8d0a08:byte
extern unk_8d0a0c:byte
extern unk_c886d8:byte
extern unk_c886dc:byte
public sub_59d7f0
public loc_59d80f
public loc_59d816
public loc_59d840
public loc_59d861
public loc_59d870
public loc_59d87a
public loc_59d882
public loc_59d8e0
public loc_59d8f6
public loc_59d900
public loc_59d90e
public loc_59da12
public loc_59da16
public loc_59da80
public loc_59dab4
public loc_59daf9
public loc_59db3e
public loc_59db82
public loc_59dbc7
public loc_59dc0c
public loc_59dc50
public loc_59dc95
public loc_59dcda
public loc_59dd8d
public loc_59dda0
public loc_59ddae
public loc_59ddb9
.text segment byte public use32 'CODE'
sub_59d7f0:
mov eax, dword ptr [esp + 8]
sub esp, 020h
cmp eax, 1
push ebx
push ebp
mov ebp, dword ptr [esp + 02Ch]
push esi
push edi
mov edi, ecx
jne short loc_59d80f
movzx eax, word ptr [ebp + 014h]
mov dword ptr [edi + 4], eax
jmp short loc_59d816
loc_59d80f:
movzx ecx, word ptr [ebp + 020h]
mov dword ptr [edi + 4], ecx
loc_59d816:
mov edx, dword ptr [edi + 4]
imul edx, edx, 074h
push edx
call near ptr _Znwj
mov dword ptr [edi + 8], eax
mov eax, dword ptr [edi + 4]
xor ebx, ebx
add esp, 4
cmp eax, ebx
mov dword ptr [esp + 034h], ebx
jle near ptr loc_59d8e0
xor esi, esi
jmp short loc_59d840
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_59d840:
mov eax, dword ptr [edi + 8]
mov word ptr [esi + eax*1 + 04Eh], bx
mov ecx, dword ptr [edi + 8]
mov dword ptr [esi + ecx*1 + 054h], ebx
mov ecx, dword ptr [esp + 038h]
xor eax, eax
cmp ecx, 1
jne short loc_59d861
mov eax, 1
jmp short loc_59d882
loc_59d861:
movzx edx, word ptr [ebp + 014h]
cmp edx, ebx
jle short loc_59d882
mov ecx, dword ptr [ebp + 01Ch]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_59d870:
movzx ebx, word ptr [ecx]
cmp ebx, dword ptr [esp + 034h]
jne short loc_59d87a
inc eax
loc_59d87a:
add ecx, 2
dec edx
jne short loc_59d870
xor ebx, ebx
loc_59d882:
lea edx, [eax + eax*8]
shl edx, 3
push edx
call near ptr _Znwj
mov ecx, dword ptr [edi + 8]
add esp, 4
mov dword ptr [esi + ecx*1 + 050h], eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_866e64]
call near ptr __ftol2
mov edx, 0100h
sub edx, eax
mov eax, dword ptr [edi + 8]
mov dword ptr [esi + eax*1 + 070h], edx
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [edi + 4]
inc eax
add esi, 074h
cmp eax, ecx
mov dword ptr [esp + 034h], eax
jl near ptr loc_59d840
loc_59d8e0:
xor esi, esi
cmp word ptr [ebp + 014h], bx
mov dword ptr [esp + 018h], esi
jbe near ptr loc_59dd8d
mov dword ptr [esp + 028h], ebx
jmp short loc_59d900
loc_59d8f6:
mov esi, dword ptr [esp + 018h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_59d900:
cmp dword ptr [esp + 038h], 1
je short loc_59d90e
mov ecx, dword ptr [ebp + 01Ch]
movzx esi, word ptr [ecx + esi*2]
loc_59d90e:
mov edx, dword ptr [edi + 8]
mov eax, dword ptr [ebp + 018h]
mov dword ptr [esp + 02Ch], esi
imul esi, esi, 074h
movzx ebx, word ptr [esi + edx*1 + 04Eh]
lea ecx, [esi + edx*1]
mov edx, dword ptr [esp + 028h]
mov ecx, dword ptr [ecx + 050h]
add eax, edx
movzx edx, word ptr [eax]
mov dword ptr [esp + 034h], edx
movzx edx, word ptr [eax + 2]
movzx eax, word ptr [eax + 4]
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [ebp + 8]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 034h]
lea eax, [eax + eax*2]
shl eax, 2
mov edx, dword ptr [eax + edx*1]
lea ebx, [ebx + ebx*8]
shl ebx, 3
mov dword ptr [ebx + ecx*1], edx
mov ecx, dword ptr [ebp + 8]
mov ecx, dword ptr [eax + ecx*1 + 4]
mov edx, dword ptr [edi + 8]
mov edx, dword ptr [esi + edx*1 + 050h]
mov dword ptr [edx + ebx*1 + 4], ecx
mov edx, dword ptr [ebp + 8]
mov edx, dword ptr [eax + edx*1 + 8]
mov ecx, dword ptr [edi + 8]
mov ecx, dword ptr [esi + ecx*1 + 050h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + ebx*1 + 8], edx
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [edi + 8]
mov edx, dword ptr [esi + edx*1 + 050h]
lea eax, [eax + eax*2]
shl eax, 2
mov ecx, dword ptr [eax + ecx*1]
mov dword ptr [edx + ebx*1 + 0Ch], ecx
mov edx, dword ptr [ebp + 8]
mov edx, dword ptr [eax + edx*1 + 4]
mov ecx, dword ptr [edi + 8]
mov ecx, dword ptr [esi + ecx*1 + 050h]
mov dword ptr [ecx + ebx*1 + 010h], edx
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [eax + ecx*1 + 8]
mov edx, dword ptr [edi + 8]
mov edx, dword ptr [esi + edx*1 + 050h]
mov dword ptr [edx + ebx*1 + 014h], eax
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [edi + 8]
mov edx, dword ptr [esi + edx*1 + 050h]
lea eax, [eax + eax*2]
shl eax, 2
mov ecx, dword ptr [eax + ecx*1]
mov dword ptr [edx + ebx*1 + 018h], ecx
mov edx, dword ptr [ebp + 8]
mov edx, dword ptr [eax + edx*1 + 4]
mov ecx, dword ptr [edi + 8]
mov ecx, dword ptr [esi + ecx*1 + 050h]
mov dword ptr [ecx + ebx*1 + 01Ch], edx
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [edi + 8]
mov eax, dword ptr [eax + ecx*1 + 8]
mov edx, dword ptr [esi + edx*1 + 050h]
mov dword ptr [edx + ebx*1 + 020h], eax
cmp dword ptr [esp + 038h], 1
jne short loc_59da12
mov ecx, dword ptr [ebp + 01Ch]
mov edx, dword ptr [esp + 018h]
movzx eax, word ptr [ecx + edx*2]
jmp short loc_59da16
loc_59da12:
mov eax, dword ptr [esp + 02Ch]
loc_59da16:
mov ecx, dword ptr [ebp + 024h]
mov ecx, dword ptr [ecx + eax*4]
mov edx, dword ptr [edi + 8]
mov dword ptr [esi + edx*1 + 054h], ecx
lea edx, [eax + eax*2]
mov eax, dword ptr [ebp + 030h]
mov ecx, dword ptr [eax + edx*4]
lea eax, [eax + edx*4]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], eax
call near ptr _ZN12CPostEffects16IsVisionFXActiveEv
test al, al
jne short loc_59da80
fld dword ptr ds:[AmbientLightColourForFrame]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr ds:[unk_8d0a0c]
fld dword ptr ds:[unk_c886d8]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr ds:[unk_8d0a08]
fld dword ptr ds:[unk_c886dc]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr ds:[unk_8d0a04]
loc_59da80:
mov ecx, dword ptr [ebp + 010h]
mov edx, dword ptr [esp + 034h]
movzx eax, byte ptr [ecx + edx*4]
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
fmul dword ptr [esp + 01Ch]
fadd dword ptr ds:[unk_8d0a0c]
fld dword ptr ds:[sniperZoomValue]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_59dab4
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_59dab4:
call near ptr __ftol2
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [esi + ecx*1 + 050h]
mov ecx, dword ptr [esp + 034h]
mov byte ptr [edx + ebx*1 + 03Ch], al
mov eax, dword ptr [ebp + 010h]
movzx edx, byte ptr [eax + ecx*4 + 1]
mov dword ptr [esp + 02Ch], edx
fild dword ptr [esp + 02Ch]
fmul dword ptr [esp + 020h]
fadd dword ptr ds:[unk_8d0a08]
fld dword ptr ds:[sniperZoomValue]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_59daf9
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_59daf9:
call near ptr __ftol2
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [esi + ecx*1 + 050h]
mov ecx, dword ptr [esp + 034h]
mov byte ptr [edx + ebx*1 + 03Dh], al
mov eax, dword ptr [ebp + 010h]
movzx edx, byte ptr [eax + ecx*4 + 2]
mov dword ptr [esp + 02Ch], edx
fild dword ptr [esp + 02Ch]
fmul dword ptr [esp + 024h]
fadd dword ptr ds:[unk_8d0a04]
fld dword ptr ds:[sniperZoomValue]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_59db3e
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_59db3e:
call near ptr __ftol2
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [esi + ecx*1 + 050h]
mov ecx, dword ptr [esp + 010h]
mov byte ptr [edx + ebx*1 + 03Eh], al
mov eax, dword ptr [ebp + 010h]
movzx edx, byte ptr [eax + ecx*4]
mov dword ptr [esp + 02Ch], edx
fild dword ptr [esp + 02Ch]
fmul dword ptr [esp + 01Ch]
fadd dword ptr ds:[unk_8d0a0c]
fld dword ptr ds:[sniperZoomValue]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_59db82
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_59db82:
call near ptr __ftol2
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [esi + ecx*1 + 050h]
mov ecx, dword ptr [esp + 010h]
mov byte ptr [edx + ebx*1 + 040h], al
mov eax, dword ptr [ebp + 010h]
movzx edx, byte ptr [eax + ecx*4 + 1]
mov dword ptr [esp + 02Ch], edx
fild dword ptr [esp + 02Ch]
fmul dword ptr [esp + 020h]
fadd dword ptr ds:[unk_8d0a08]
fld dword ptr ds:[sniperZoomValue]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_59dbc7
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_59dbc7:
call near ptr __ftol2
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [esi + ecx*1 + 050h]
mov ecx, dword ptr [esp + 010h]
mov byte ptr [edx + ebx*1 + 041h], al
mov eax, dword ptr [ebp + 010h]
movzx edx, byte ptr [eax + ecx*4 + 2]
mov dword ptr [esp + 02Ch], edx
fild dword ptr [esp + 02Ch]
fmul dword ptr [esp + 024h]
fadd dword ptr ds:[unk_8d0a04]
fld dword ptr ds:[sniperZoomValue]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_59dc0c
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_59dc0c:
call near ptr __ftol2
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [esi + ecx*1 + 050h]
mov ecx, dword ptr [esp + 014h]
mov byte ptr [edx + ebx*1 + 042h], al
mov eax, dword ptr [ebp + 010h]
movzx edx, byte ptr [eax + ecx*4]
mov dword ptr [esp + 02Ch], edx
fild dword ptr [esp + 02Ch]
fmul dword ptr [esp + 01Ch]
fadd dword ptr ds:[unk_8d0a0c]
fld dword ptr ds:[sniperZoomValue]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_59dc50
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_59dc50:
call near ptr __ftol2
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [esi + ecx*1 + 050h]
mov ecx, dword ptr [esp + 014h]
mov byte ptr [edx + ebx*1 + 044h], al
mov eax, dword ptr [ebp + 010h]
movzx edx, byte ptr [eax + ecx*4 + 1]
mov dword ptr [esp + 02Ch], edx
fild dword ptr [esp + 02Ch]
fmul dword ptr [esp + 020h]
fadd dword ptr ds:[unk_8d0a08]
fld dword ptr ds:[sniperZoomValue]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_59dc95
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_59dc95:
call near ptr __ftol2
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [esi + ecx*1 + 050h]
mov ecx, dword ptr [esp + 014h]
mov byte ptr [edx + ebx*1 + 045h], al
mov eax, dword ptr [ebp + 010h]
movzx edx, byte ptr [eax + ecx*4 + 2]
mov dword ptr [esp + 02Ch], edx
fild dword ptr [esp + 02Ch]
fmul dword ptr [esp + 024h]
fadd dword ptr ds:[unk_8d0a04]
fld dword ptr ds:[sniperZoomValue]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_59dcda
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_59dcda:
call near ptr __ftol2
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [esi + ecx*1 + 050h]
mov byte ptr [edx + ebx*1 + 046h], al
mov ecx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [edi + 8]
mov edx, dword ptr [esi + edx*1 + 050h]
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [ecx + eax*8]
mov dword ptr [edx + ebx*1 + 024h], ecx
mov edx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [edx + eax*8 + 4]
mov ecx, dword ptr [edi + 8]
mov ecx, dword ptr [esi + ecx*1 + 050h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + ebx*1 + 028h], edx
mov ecx, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ecx + eax*8]
mov edx, dword ptr [edi + 8]
mov edx, dword ptr [esi + edx*1 + 050h]
mov dword ptr [edx + ebx*1 + 02Ch], ecx
mov edx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [edx + eax*8 + 4]
mov ecx, dword ptr [edi + 8]
mov ecx, dword ptr [esi + ecx*1 + 050h]
mov eax, dword ptr [esp + 014h]
mov dword ptr [ecx + ebx*1 + 030h], edx
mov ecx, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ecx + eax*8]
mov edx, dword ptr [edi + 8]
mov edx, dword ptr [esi + edx*1 + 050h]
mov dword ptr [edx + ebx*1 + 034h], ecx
mov edx, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [edi + 8]
mov ecx, dword ptr [esi + ecx*1 + 050h]
mov edx, dword ptr [edx + eax*8 + 4]
mov dword ptr [ecx + ebx*1 + 038h], edx
mov eax, dword ptr [edi + 8]
inc word ptr [esi + eax*1 + 04Eh]
movzx ecx, word ptr [ebp + 014h]
lea esi, [esi + eax*1 + 04Eh]
mov eax, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 028h]
inc eax
add esi, 6
cmp eax, ecx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 028h], esi
jl near ptr loc_59d8f6
xor ebx, ebx
loc_59dd8d:
mov eax, dword ptr [edi + 4]
xor edx, edx
cmp eax, ebx
jle short loc_59ddb9
xor ecx, ecx
jmp short loc_59dda0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_59dda0:
mov eax, dword ptr [edi + 8]
mov eax, dword ptr [ecx + eax*1 + 054h]
cmp eax, ebx
je short loc_59ddae
inc dword ptr [eax + 054h]
loc_59ddae:
mov eax, dword ptr [edi + 4]
inc edx
add ecx, 074h
cmp edx, eax
jl short loc_59dda0
loc_59ddb9:
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
