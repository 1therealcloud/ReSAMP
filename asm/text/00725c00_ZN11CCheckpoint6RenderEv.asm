.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z15FindPlayerCoorsi:near
extern _ZN10C3dMarkers11PlaceMarkerEjtR7CVectorfhhhhtfsfffb:near
extern _ZN10C3dMarkers17DirectionArrowSetE7CVectorfiiiifff:near
extern _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_:near
extern _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb:near
extern _ZN7CSprite18RenderOneXLUSpriteEfffffhhhsfhhhff:near
extern fOne:byte
extern gpFinishFlagTex:byte
extern unk_858b3c:byte
extern unk_858b8c:byte
extern unk_858ce8:byte
extern unk_8652dc:byte
public _ZN11CCheckpoint6RenderEv
public loc_725c1c
public loc_725c5f
public loc_725d78
public loc_725db0
public loc_725db2
public loc_725e66
public loc_725f05
public loc_725f10
public loc_725fe1
public loc_72602f
public loc_726038
.text segment byte public use32 'CODE'
_ZN11CCheckpoint6RenderEv:
sub esp, 054h
push ebx
push ebp
push esi
mov esi, ecx
movzx eax, word ptr [esi]
cmp eax, 8
push edi
db 0Fh,087h,01Ah,04h,00h,00h ; ja 0x72602f
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x726038]
dd offset loc_726038
loc_725c1c:
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [esi + 014h]
push 0
push 0
lea eax, [esp + 018h]
push eax
mov eax, dword ptr [esi + 010h]
push ecx
lea edi, [esi + 010h]
push edx
push eax
mov byte ptr [esp + 02Ch], 1
call near ptr _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_
add esp, 018h
test al, al
je short loc_725c5f
fld dword ptr [esp + 010h]
fcomp dword ptr [esi + 018h]
fnstsw ax
test ah, 1
jne short loc_725c5f
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi + 018h], ecx
mov byte ptr [esp + 014h], 0
loc_725c5f:
movzx edx, byte ptr [esi + 9]
movzx eax, byte ptr [esi + 0Ah]
movzx ebp, byte ptr [esi + 8]
mov ecx, edi
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [ecx]
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 030h], ecx
xor bl, bl
cmp word ptr [esi], 1
fld dword ptr [esp + 030h]
fadd dword ptr ds:[unk_858b3c]
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 02Ch], eax
fstp dword ptr [esp + 030h]
jne near ptr loc_725db0
mov edx, dword ptr ds:[gpFinishFlagTex]
mov eax, dword ptr [edx]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 1
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 2
call dword ptr [edx + 020h]
push 1
push 0
lea eax, [esp + 048h]
push eax
lea ecx, [esp + 050h]
push ecx
lea edx, [esp + 06Ch]
push edx
lea eax, [esp + 064h]
push eax
call near ptr _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb
add esp, 040h
test al, al
je short loc_725d78
fld dword ptr ds:[fOne]
xor ecx, ecx
fdiv dword ptr [esp + 03Ch]
mov cl, byte ptr [esi + 0Bh]
push 0
push 0
xor edx, edx
mov dl, byte ptr [esi + 0Ah]
xor eax, eax
mov al, byte ptr [esi + 9]
push ecx
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + 8]
fstp dword ptr [esp]
fld dword ptr [esp + 028h]
fmul dword ptr [esi + 02Ch]
push 0FFh
push edx
mov edx, dword ptr [esp + 054h]
push eax
mov eax, dword ptr [esp + 054h]
fmul dword ptr ds:[unk_858b8c]
push ecx
mov ecx, dword ptr [esp + 054h]
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [esp + 044h]
fmul dword ptr [esi + 02Ch]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
push edx
push eax
push ecx
call near ptr _ZN7CSprite18RenderOneXLUSpriteEfffffhhhsfhhhff
add esp, 034h
loc_725d78:
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [edx + 020h]
add esp, 020h
jmp short loc_725db2
loc_725db0:
mov bl, 1
loc_725db2:
mov eax, dword ptr [esp + 014h]
fld dword ptr [esi + 02Ch]
mov ecx, dword ptr [esi + 028h]
fmul dword ptr ds:[unk_858ce8]
push eax
mov eax, dword ptr [esp + 024h]
push 0
push 0
push 0
push 1
push ecx
mov ecx, dword ptr [esp + 03Ch]
xor edx, edx
mov dx, word ptr [esi + 0Ch]
push edx
mov edx, dword ptr [esi + 4]
push 080h
push eax
push ecx
push ebp
push ecx
fstp dword ptr [esp]
push edi
push 2
push edx
call near ptr _ZN10C3dMarkers11PlaceMarkerEjtR7CVectorfhhhhtfsfffb
add esp, 03Ch
cmp bl, 1
jne near ptr loc_72602f
cmp word ptr [esi], 0
jne near ptr loc_72602f
fld dword ptr [esi + 024h]
mov ecx, dword ptr [edi]
fchs
mov edx, dword ptr [edi + 4]
sub esp, 0Ch
fstp dword ptr [esp + 8]
fld dword ptr [esi + 020h]
fchs
fstp dword ptr [esp + 4]
fld dword ptr [esi + 01Ch]
fchs
fstp dword ptr [esp]
push 0FFh
fld dword ptr [esi + 02Ch]
push 040h
fmul dword ptr ds:[unk_8652dc]
push 040h
push 0FFh
sub esp, 010h
fstp dword ptr [esp + 0Ch]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edi + 8]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
call near ptr _ZN10C3dMarkers17DirectionArrowSetE7CVectorfiiiifff
add esp, 02Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 054h
ret
loc_725e66:
lea edx, [esp + 058h]
push -1
push edx
lea edi, [esi + 010h]
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax]
fsub dword ptr [edi]
add esp, 8
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edi + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [esi + 02Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fcompp
fnstsw ax
test ah, 041h
jp near ptr loc_72602f
mov eax, dword ptr [esi + 024h]
mov ecx, dword ptr [esi + 020h]
mov edx, dword ptr [esi + 01Ch]
push 0
push eax
push ecx
mov ecx, dword ptr [esi + 028h]
push edx
xor eax, eax
mov ax, word ptr [esi + 0Eh]
xor edx, edx
mov dx, word ptr [esi + 0Ch]
push eax
push ecx
push edx
xor eax, eax
mov al, byte ptr [esi + 0Bh]
xor ecx, ecx
mov cl, byte ptr [esi + 0Ah]
xor edx, edx
mov dl, byte ptr [esi + 9]
push eax
xor eax, eax
mov al, byte ptr [esi + 8]
push ecx
mov ecx, dword ptr [esi + 02Ch]
push edx
mov edx, dword ptr [esi + 4]
push eax
push ecx
push edi
push 4
push edx
call near ptr _ZN10C3dMarkers11PlaceMarkerEjtR7CVectorfhhhhtfsfffb
add esp, 03Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 054h
ret
loc_725f05:
mov ebx, 1
mov dword ptr [esp + 014h], ebx
mov edi, edi
loc_725f10:
fild dword ptr [esp + 014h]
mov eax, dword ptr [esi + 034h]
mov dword ptr [esp + 010h], eax
push 0
fld st(0)
fmul dword ptr [esi + 01Ch]
fld st(1)
fmul dword ptr [esi + 020h]
fstp dword ptr [esp + 03Ch]
fxch st(1)
fmul dword ptr [esi + 024h]
fstp dword ptr [esp + 040h]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 03Ch]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 058h]
fxch st(1)
fadd dword ptr [esi + 010h]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 044h], ecx
fadd dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 024h]
push ecx
xor ecx, ecx
mov cx, word ptr [esi + 0Eh]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 034h]
fadd dword ptr [esi + 018h]
mov dword ptr [esp + 04Ch], edx
mov edx, dword ptr [esi + 020h]
push edx
mov edx, dword ptr [esi + 028h]
fstp dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [esp + 054h], eax
mov eax, dword ptr [esi + 01Ch]
push eax
push ecx
push edx
xor eax, eax
mov ax, word ptr [esi + 0Ch]
xor edx, edx
mov dl, byte ptr [esi + 0Bh]
mov cl, bl
shl cl, 4
sub dl, cl
xor ecx, ecx
mov cl, byte ptr [esi + 9]
push eax
xor eax, eax
mov al, byte ptr [esi + 0Ah]
push edx
xor edx, edx
mov dl, byte ptr [esi + 8]
push eax
mov eax, dword ptr [esi + 02Ch]
push ecx
lea ecx, [esp + 068h]
push edx
mov edx, dword ptr [esi + 4]
push eax
push ecx
push 4
push edx
call near ptr _ZN10C3dMarkers11PlaceMarkerEjtR7CVectorfhhhhtfsfffb
add esp, 03Ch
inc ebx
cmp ebx, 4
mov dword ptr [esp + 014h], ebx
jl near ptr loc_725f10
loc_725fe1:
mov eax, dword ptr [esi + 024h]
mov ecx, dword ptr [esi + 020h]
mov edx, dword ptr [esi + 01Ch]
push 0
push eax
push ecx
mov ecx, dword ptr [esi + 028h]
push edx
xor eax, eax
mov ax, word ptr [esi + 0Eh]
xor edx, edx
mov dx, word ptr [esi + 0Ch]
push eax
push ecx
xor eax, eax
mov al, byte ptr [esi + 0Bh]
push edx
xor ecx, ecx
mov cl, byte ptr [esi + 0Ah]
xor edx, edx
mov dl, byte ptr [esi + 9]
push eax
xor eax, eax
mov al, byte ptr [esi + 8]
push ecx
mov ecx, dword ptr [esi + 02Ch]
push edx
lea edx, [esi + 010h]
push eax
mov eax, dword ptr [esi + 4]
push ecx
push edx
push 4
push eax
call near ptr _ZN10C3dMarkers11PlaceMarkerEjtR7CVectorfhhhhtfsfffb
add esp, 03Ch
loc_72602f:
pop edi
pop esi
pop ebp
pop ebx
add esp, 054h
ret
nop
loc_726038:
dd offset loc_725c1c
dd offset loc_725c1c
dd offset loc_725c1c
dd offset loc_725e66
dd offset loc_725fe1
dd offset loc_725fe1
dd offset loc_725f05
dd offset loc_725fe1
dd offset loc_725fe1
nop
nop
nop
nop
.text ends
end
