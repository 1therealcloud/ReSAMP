.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _Z35RwTexDictionaryFindHashNamedTextureP15RwTexDictionaryj:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlayerPed23GetWeaponRadiusOnScreenEv:near
extern _ZN11CTheScripts14bDrawCrossHairE:byte
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CKeyGen17AppendStringToKeyEjPKc:near
extern _ZN7CSprite18RenderOneXLUSpriteEfffffhhhsfhhhff:near
extern _ZN9CSprite2d4DrawERK5CRectRK5CRGBA:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
extern _ZNK7CWeapon11IsTypeMeleeEv:near
extern aCrosshair:byte
extern fOne:byte
extern g_blendDist_:byte
extern unk_858b8c:byte
extern unk_858cc4:byte
extern unk_858fb4:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_859a44:byte
extern unk_85f114:byte
extern unk_863b34:byte
extern unk_866c74:byte
extern unk_b6ec10:byte
extern unk_b6ec14:byte
extern unk_b6f080:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_bab200:byte
extern unk_bab204:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN4CHud14DrawCrossHairsEv
public loc_58e07d
public loc_58e083
public loc_58e0bb
public loc_58e0c0
public loc_58e0fa
public loc_58e126
public loc_58e128
public loc_58e167
public loc_58e18d
public loc_58e1b8
public loc_58e1cc
public loc_58e1df
public loc_58e1e1
public loc_58e1fa
public loc_58e24a
public loc_58e2e5
public loc_58e4a6
public loc_58e4df
public loc_58e6b2
public loc_58e74f
public loc_58e7a0
public loc_58e7f2
public loc_58e81a
public loc_58e873
public loc_58e87b
public loc_58e89f
public loc_58eabd
public loc_58eabe
public loc_58eae7
.text segment byte public use32 'CODE'
_ZN4CHud14DrawCrossHairsEv:
sub esp, 030h
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
movzx ecx, byte ptr ds:[unk_b6f081]
imul eax, eax, 0190h
imul ecx, ecx, 0238h
push ebx
push edi
mov edi, dword ptr [eax + _ZN6CWorld7PlayersE]
mov ax, word ptr [ecx + unk_b6f1a8]
xor bl, bl
db 066h,03Dh,07h,00h ; cmp ax, 7
mov byte ptr [esp + 0Bh], 0
je short loc_58e07d
db 066h,03Dh,010h,00h ; cmp ax, 0x10
je short loc_58e083
db 066h,03Dh,08h,00h ; cmp ax, 8
je short loc_58e07d
db 066h,03Dh,033h,00h ; cmp ax, 0x33
je short loc_58e07d
db 066h,03Dh,022h,00h ; cmp ax, 0x22
je short loc_58e07d
db 066h,03Dh,02Dh,00h ; cmp ax, 0x2d
je short loc_58e07d
db 066h,03Dh,02Eh,00h ; cmp ax, 0x2e
jne short loc_58e0fa
loc_58e07d:
db 066h,03Dh,010h,00h ; cmp ax, 0x10
jne short loc_58e0c0
loc_58e083:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_58e0c0
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp word ptr [eax + 022h], 0208h
je short loc_58e0bb
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp word ptr [eax + 022h], 01A9h
jne short loc_58e0c0
loc_58e0bb:
mov byte ptr [esp + 0Bh], 1
loc_58e0c0:
movzx edx, byte ptr ds:[unk_b6f081]
imul edx, edx, 0238h
cmp word ptr [edx + unk_b6f1a8], 010h
je short loc_58e0fa
test edi, edi
je short loc_58e0fa
movsx eax, byte ptr [edi + 0718h]
imul eax, eax, 01Ch
lea ecx, [eax + edi*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
jne short loc_58e0fa
mov byte ptr [esp + 0Bh], 1
loc_58e0fa:
movzx ecx, byte ptr ds:[unk_b6f081]
imul ecx, ecx, 0238h
mov ax, word ptr [ecx + unk_b6f1a8]
db 066h,03Dh,02Ah,00h ; cmp ax, 0x2a
je short loc_58e126
db 066h,03Dh,028h,00h ; cmp ax, 0x28
je short loc_58e126
db 066h,03Dh,034h,00h ; cmp ax, 0x34
je short loc_58e126
db 066h,03Dh,027h,00h ; cmp ax, 0x27
jne short loc_58e128
loc_58e126:
mov bl, 1
loc_58e128:
mov eax, dword ptr [edi + 071Ch]
test eax, eax
jne near ptr loc_58e1e1
mov edx, dword ptr [edi + 0480h]
test byte ptr [edx + 034h], 8
je near ptr loc_58e1e1
mov ecx, dword ptr [edi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
je short loc_58e167
mov ecx, dword ptr [edi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
mov cl, byte ptr [eax + 0Eh]
test cl, cl
jne short loc_58e1e1
loc_58e167:
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
mov cx, word ptr [eax + unk_b6f1a8]
cmp cx, 035h
je short loc_58e18d
cmp cx, 037h
je short loc_58e18d
cmp cx, 041h
jne short loc_58e1e1
loc_58e18d:
mov eax, dword ptr [edi + 0530h]
cmp eax, 03Bh
je short loc_58e1e1
cmp eax, 039h
je short loc_58e1e1
movsx edx, byte ptr [edi + 0718h]
imul edx, edx, 01Ch
mov eax, dword ptr [edx + edi*1 + 05A0h]
cmp eax, 016h
jl short loc_58e1b8
cmp eax, 01Fh
jle short loc_58e1cc
loc_58e1b8:
cmp eax, 020h
je short loc_58e1cc
cmp eax, 021h
je short loc_58e1cc
cmp eax, 026h
je short loc_58e1cc
cmp eax, 025h
jne short loc_58e1e1
loc_58e1cc:
cmp cx, 035h
jne short loc_58e1df
mov al, byte ptr ds:[unk_b6f080]
test al, al
je short loc_58e1df
xor bl, bl
jmp short loc_58e1e1
loc_58e1df:
mov bl, 1
loc_58e1e1:
mov al, byte ptr [esp + 0Bh]
test al, al
jne short loc_58e1fa
test bl, bl
jne short loc_58e1fa
mov eax, dword ptr ds:[_ZN11CTheScripts14bDrawCrossHairE]
test eax, eax
je near ptr loc_58eae7
loc_58e1fa:
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [ecx + 020h]
mov cl, byte ptr ds:[unk_b6f081]
add esp, 010h
test bl, bl
je near ptr loc_58e4a6
movzx edx, cl
imul edx, edx, 0238h
mov ax, word ptr [edx + unk_b6f1a8]
db 066h,03Dh,035h,00h ; cmp ax, 0x35
je short loc_58e24a
db 066h,03Dh,037h,00h ; cmp ax, 0x37
je short loc_58e24a
db 066h,03Dh,041h,00h ; cmp ax, 0x41
jne near ptr loc_58e4a6
loc_58e24a:
fild dword ptr ds:[unk_c17044]
mov ecx, edi
fmul dword ptr ds:[unk_b6ec14]
fstp dword ptr [esp + 014h]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_b6ec10]
fstp dword ptr [esp + 010h]
call near ptr _ZN10CPlayerPed23GetWeaponRadiusOnScreenEv
fst dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 044h
jp short loc_58e2e5
fld dword ptr [esp + 014h]
push 0FFh
fsub dword ptr ds:[fOne]
push 0FFh
push 0FFh
push 0FFh
fstp dword ptr [esp + 038h]
lea ecx, [esp + 034h]
fld dword ptr [esp + 020h]
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 024h]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 020h]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 03Ch]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea eax, [esp + 02Ch]
push eax
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
loc_58e2e5:
fild dword ptr ds:[unk_c17044]
push 0FFh
push 0FFh
push 0FFh
fmul dword ptr ds:[unk_859520]
push 0FFh
fmul dword ptr ds:[unk_859a44]
fmul dword ptr [esp + 028h]
fst dword ptr [esp + 030h]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_859a44]
fmul dword ptr [esp + 028h]
fst dword ptr [esp + 034h]
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b8c]
fst dword ptr [esp + 02Ch]
fadd dword ptr [esp + 024h]
fsub st(0), st(2)
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [esp + 038h], ecx
lea ecx, [esp + 02Ch]
fst dword ptr [esp + 01Ch]
fadd dword ptr [esp + 020h]
fsub st(0), st(1)
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
fstp st(0)
mov dword ptr [esp + 044h], edx
fstp st(0)
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 028h]
fst dword ptr [esp + 020h]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 024h]
fst dword ptr [esp + 01Ch]
fstp dword ptr [esp + 03Ch]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea eax, [esp + 02Ch]
push eax
mov ecx, offset unk_bab200
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
push 0FFh
fst dword ptr [esp + 024h]
push 0FFh
fstp dword ptr [esp + 030h]
push 0FFh
mov dword ptr [esp + 040h], ecx
push 0FFh
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 040h], edx
mov dword ptr [esp + 03Ch], eax
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea ecx, [esp + 02Ch]
push ecx
mov ecx, offset unk_bab200
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 024h]
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 028h], edx
fst dword ptr [esp + 024h]
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 0Ch]
push 0FFh
push 0FFh
push 0FFh
mov dword ptr [esp + 038h], ecx
push 0FFh
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 040h], eax
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea edx, [esp + 02Ch]
push edx
mov ecx, offset unk_bab200
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 010h]
push 0FFh
push 0FFh
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esp + 014h]
push 0FFh
mov dword ptr [esp + 040h], ecx
push 0FFh
lea ecx, [esp + 034h]
mov dword ptr [esp + 040h], edx
mov dword ptr [esp + 03Ch], eax
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea ecx, [esp + 02Ch]
push ecx
mov ecx, offset unk_bab200
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
jmp near ptr loc_58eabe
loc_58e4a6:
cmp dword ptr ds:[_ZN11CTheScripts14bDrawCrossHairE], 2
je near ptr loc_58e6b2
movzx edx, cl
imul edx, edx, 0238h
mov ax, word ptr [edx + unk_b6f1a8]
db 066h,03Dh,022h,00h ; cmp ax, 0x22
je short loc_58e4df
db 066h,03Dh,02Ah,00h ; cmp ax, 0x2a
je short loc_58e4df
db 066h,03Dh,029h,00h ; cmp ax, 0x29
je short loc_58e4df
db 066h,03Dh,02Dh,00h ; cmp ax, 0x2d
jne near ptr loc_58e6b2
loc_58e4df:
fild dword ptr ds:[unk_c17044]
mov eax, dword ptr ds:[unk_c17044]
cdq
sub eax, edx
fmul dword ptr ds:[unk_859520]
sar eax, 1
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859a44]
cdq
sub eax, edx
sar eax, 1
fst dword ptr [esp + 024h]
push 0FFh
fild dword ptr ds:[unk_c17048]
push 0FFh
push 0FFh
push 0FFh
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_859a44]
fst dword ptr [esp + 030h]
fild dword ptr [esp + 02Ch]
mov dword ptr [esp + 02Ch], eax
fxch st(2)
fmul dword ptr ds:[unk_858b8c]
fsubp st(2), st(0)
fxch st(1)
fstp dword ptr [esp + 028h]
fild dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 028h]
fxch st(1)
mov dword ptr [esp + 038h], eax
fmul dword ptr ds:[unk_858b8c]
fsubp st(1), st(0)
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [esp + 044h], ecx
lea ecx, [esp + 02Ch]
fadd dword ptr [esp + 028h]
fst dword ptr [esp + 020h]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 024h]
fst dword ptr [esp + 01Ch]
fstp dword ptr [esp + 03Ch]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea edx, [esp + 02Ch]
push edx
mov ecx, offset unk_bab200
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 0Ch]
push 0FFh
fst dword ptr [esp + 028h]
push 0FFh
fstp dword ptr [esp + 030h]
push 0FFh
mov dword ptr [esp + 03Ch], ecx
push 0FFh
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 03Ch], edx
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea eax, [esp + 02Ch]
push eax
mov ecx, offset unk_bab200
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
fld dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
fadd dword ptr [esp + 020h]
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
push 0FFh
push 0FFh
fst dword ptr [esp + 028h]
push 0FFh
fstp dword ptr [esp + 040h]
mov dword ptr [esp + 034h], ecx
push 0FFh
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 040h], edx
mov dword ptr [esp + 03Ch], eax
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea ecx, [esp + 02Ch]
push ecx
mov ecx, offset unk_bab200
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 020h]
push 0FFh
push 0FFh
mov dword ptr [esp + 030h], edx
mov edx, dword ptr [esp + 014h]
push 0FFh
mov dword ptr [esp + 03Ch], ecx
push 0FFh
lea ecx, [esp + 034h]
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 03Ch], edx
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea eax, [esp + 02Ch]
push eax
mov ecx, offset unk_bab200
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
jmp near ptr loc_58eabe
loc_58e6b2:
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
push 2
push 9
call dword ptr [ecx + 020h]
push -1
call near ptr _Z13FindPlayerPedi
movsx edx, byte ptr [eax + 0718h]
imul edx, edx, 01Ch
mov ecx, dword ptr [edx + eax*1 + 05A0h]
mov esi, 02Bh
add esp, 0Ch
cmp ecx, esi
je near ptr loc_58e7a0
push -1
call near ptr _Z13FindPlayerPedi
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
mov edx, dword ptr [ecx + eax*1 + 05A0h]
add esp, 4
cmp edx, 022h
je near ptr loc_58e7a0
cmp dword ptr ds:[_ZN11CTheScripts14bDrawCrossHairE], 2
je near ptr loc_58e7a0
movzx edx, byte ptr ds:[unk_b6f081]
imul edx, edx, 0238h
mov ax, word ptr [edx + unk_b6f1a8]
db 066h,03Dh,08h,00h ; cmp ax, 8
je short loc_58e74f
db 066h,03Dh,010h,00h ; cmp ax, 0x10
je short loc_58e74f
db 066h,03Dh,028h,00h ; cmp ax, 0x28
je short loc_58e74f
db 066h,03Dh,033h,00h ; cmp ax, 0x33
je short loc_58e74f
db 066h,03Dh,034h,00h ; cmp ax, 0x34
jne near ptr loc_58eabd
loc_58e74f:
fild dword ptr ds:[unk_c17044]
mov esi, dword ptr ds:[unk_bab204]
fmul dword ptr ds:[unk_859520]
fld dword ptr ds:[unk_85f114]
fmul st(0), st(1)
fstp dword ptr [esp + 020h]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fld dword ptr ds:[unk_85f114]
fmul st(0), st(1)
fstp dword ptr [esp + 01Ch]
fxch st(1)
fmul dword ptr ds:[g_blendDist_]
fstp dword ptr [esp + 014h]
fmul dword ptr ds:[g_blendDist_]
fstp dword ptr [esp + 010h]
jmp near ptr loc_58e89f
loc_58e7a0:
push -1
call near ptr _Z13FindPlayerPedi
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
mov edx, dword ptr [ecx + eax*1 + 05A0h]
add esp, 4
cmp edx, esi
je short loc_58e7f2
cmp dword ptr ds:[_ZN11CTheScripts14bDrawCrossHairE], 2
je short loc_58e7f2
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_863b34]
fstp dword ptr [esp + 020h]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_863b34]
jmp short loc_58e81a
loc_58e7f2:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858fb4]
fstp dword ptr [esp + 020h]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_866c74]
loc_58e81a:
movsx edx, byte ptr [edi + 0718h]
imul edx, edx, 01Ch
mov eax, dword ptr [edx + edi*1 + 05A0h]
push 1
push eax
fstp dword ptr [esp + 024h]
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 0Ch]
add esp, 8
test eax, eax
jle near ptr loc_58eabd
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx ecx, word ptr [eax + 0Ah]
mov edx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov esi, dword ptr [edx + 4]
cmp byte ptr [ecx + esi*1], 0
jns short loc_58e873
xor ecx, ecx
jmp short loc_58e87b
loc_58e873:
mov edx, dword ptr [edx]
lea ecx, [ecx + ecx*2]
lea ecx, [edx + ecx*4]
loc_58e87b:
mov esi, dword ptr [ecx]
test esi, esi
je near ptr loc_58eabd
mov eax, dword ptr [eax + 4]
push offset aCrosshair
push eax
call near ptr _ZN7CKeyGen17AppendStringToKeyEjPKc
push eax
push esi
call near ptr _Z35RwTexDictionaryFindHashNamedTextureP15RwTexDictionaryj
add esp, 010h
mov esi, eax
loc_58e89f:
test esi, esi
je near ptr loc_58eabd
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 3
push 2
call dword ptr [ecx + 020h]
mov edx, dword ptr [esi]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 1
call dword ptr [eax + 020h]
fld dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858b8c]
mov eax, dword ptr ds:[unk_c17048]
add esp, 018h
push 0
fstp dword ptr [esp + 01Ch]
push 0
fld dword ptr [esp + 028h]
mov esi, dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b8c]
push 0FFh
cdq
push 03C23D70Ah
push 0FFh
fstp dword ptr [esp + 030h]
mov edi, dword ptr [esp + 030h]
sub eax, edx
sar eax, 1
push 0FFh
mov dword ptr [esp + 040h], eax
fild dword ptr [esp + 040h]
mov eax, dword ptr ds:[unk_c17044]
push 0FFh
push 0FFh
fsub dword ptr [esp + 038h]
push esi
cdq
push edi
fsub dword ptr [esp + 038h]
sub eax, edx
push 03F800000h
sub esp, 8
sar eax, 1
mov dword ptr [esp + 05Ch], eax
fstp dword ptr [esp + 4]
fild dword ptr [esp + 05Ch]
fsub dword ptr [esp + 050h]
fsub dword ptr [esp + 048h]
fstp dword ptr [esp]
call near ptr _ZN7CSprite18RenderOneXLUSpriteEfffffhhhsfhhhff
mov eax, dword ptr ds:[unk_c17048]
add esp, 034h
push 0
push 1
push 0FFh
push 03C23D70Ah
cdq
push 0FFh
sub eax, edx
push 0FFh
sar eax, 1
mov dword ptr [esp + 040h], eax
fild dword ptr [esp + 040h]
mov eax, dword ptr ds:[unk_c17044]
push 0FFh
push 0FFh
fsub dword ptr [esp + 038h]
push esi
push edi
cdq
fsub dword ptr [esp + 038h]
push 03F800000h
sub esp, 8
sub eax, edx
sar eax, 1
fstp dword ptr [esp + 4]
mov dword ptr [esp + 05Ch], eax
fild dword ptr [esp + 05Ch]
fadd dword ptr [esp + 050h]
fadd dword ptr [esp + 048h]
fstp dword ptr [esp]
call near ptr _ZN7CSprite18RenderOneXLUSpriteEfffffhhhsfhhhff
mov eax, dword ptr ds:[unk_c17048]
add esp, 034h
push 1
push 0
push 0FFh
cdq
push 03C23D70Ah
push 0FFh
sub eax, edx
sar eax, 1
push 0FFh
mov dword ptr [esp + 040h], eax
fild dword ptr [esp + 040h]
mov eax, dword ptr ds:[unk_c17044]
push 0FFh
push 0FFh
fadd dword ptr [esp + 038h]
push esi
cdq
push edi
fadd dword ptr [esp + 038h]
sub eax, edx
push 03F800000h
sub esp, 8
sar eax, 1
mov dword ptr [esp + 05Ch], eax
fstp dword ptr [esp + 4]
fild dword ptr [esp + 05Ch]
fsub dword ptr [esp + 050h]
fsub dword ptr [esp + 048h]
fstp dword ptr [esp]
call near ptr _ZN7CSprite18RenderOneXLUSpriteEfffffhhhsfhhhff
mov eax, dword ptr ds:[unk_c17048]
add esp, 034h
push 1
push 1
push 0FFh
cdq
push 03C23D70Ah
push 0FFh
sub eax, edx
sar eax, 1
push 0FFh
mov dword ptr [esp + 040h], eax
fild dword ptr [esp + 040h]
mov eax, dword ptr ds:[unk_c17044]
push 0FFh
push 0FFh
fadd dword ptr [esp + 038h]
push esi
cdq
push edi
fadd dword ptr [esp + 038h]
sub eax, edx
push 03F800000h
sub esp, 8
sar eax, 1
mov dword ptr [esp + 05Ch], eax
fstp dword ptr [esp + 4]
fild dword ptr [esp + 05Ch]
fadd dword ptr [esp + 050h]
fadd dword ptr [esp + 048h]
fstp dword ptr [esp]
call near ptr _ZN7CSprite18RenderOneXLUSpriteEfffffhhhsfhhhff
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [ecx + 020h]
add esp, 03Ch
loc_58eabd:
pop esi
loc_58eabe:
mov edx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [ecx + 020h]
add esp, 018h
loc_58eae7:
pop edi
pop ebx
add esp, 030h
ret
db 090h,090h,090h
.text ends
end
