.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN17CEntryExitManager17ms_exitEnterStateE:byte
extern _ZN4CHud13m_ItemToFlashE:byte
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CRadar7DrawMapEv:near
extern _ZN6CRadar9DrawBlipsEf:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN9CSprite2d4DrawERK5CRectRK5CRGBA:near
extern _ZN9CSprite2d4DrawEffffffffRK5CRGBA:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern _max:near
extern dummy_43E0E0:near
extern fZero:byte
extern g_blendDist_:byte
extern unk_85862c:byte
extern unk_858a10:byte
extern unk_858a48:byte
extern unk_858b4c:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858c80:byte
extern unk_858ca0:byte
extern unk_858fe4:byte
extern unk_858fe8:byte
extern unk_859008:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_859ab0:byte
extern unk_866b70:byte
extern unk_866b74:byte
extern unk_866b78:byte
extern unk_866c08:byte
extern unk_ba676c:byte
extern unk_bab208:byte
extern unk_bab20c:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern vector_constructor_403D60:near
public _ZN4CHud9DrawRadarEv
public loc_58a36e
public loc_58a4b0
public loc_58a556
public loc_58a594
public loc_58a5a8
public loc_58a5cc
public loc_58a676
public loc_58a68c
public loc_58a68f
public loc_58a6bb
public loc_58a6c1
public loc_58a782
public loc_58aa2a
public loc_58aa32
.text segment byte public use32 'CODE'
_ZN4CHud9DrawRadarEv:
mov eax, dword ptr ds:[_ZN17CEntryExitManager17ms_exitEnterStateE]
sub esp, 034h
cmp eax, 1
je near ptr loc_58aa32
cmp eax, 2
je near ptr loc_58aa32
cmp dword ptr ds:[unk_ba676c], 2
je near ptr loc_58aa32
cmp word ptr ds:[_ZN4CHud13m_ItemToFlashE], 8
jne short loc_58a36e
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 8
je near ptr loc_58aa32
loc_58a36e:
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 7
call dword ptr [ecx + 020h]
add esp, 010h
call near ptr _ZN6CRadar7DrawMapEv
cmp dword ptr ds:[unk_ba676c], 1
je near ptr loc_58aa2a
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_58a556
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 4
jne near ptr loc_58a556
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp word ptr [eax + 022h], 021Bh
je near ptr loc_58a556
push esi
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov esi, dword ptr [eax + 014h]
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov eax, dword ptr [eax + 014h]
fld dword ptr [eax + 8]
mov edx, dword ptr [esi + 028h]
add esp, 010h
fchs
push offset dummy_43E0E0
fstp dword ptr [esp + 010h]
push 4
push 8
lea ecx, [esp + 024h]
push ecx
mov dword ptr [esp + 018h], edx
call near ptr vector_constructor_403D60
fld dword ptr [esp + 0Ch]
fld dword ptr [esp + 8]
xor eax, eax
fpatan
mov dword ptr [esp + 4], eax
pop esi
fchs
fsub dword ptr ds:[unk_859ab0]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fld dword ptr ds:[unk_866b78]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[unk_859008]
fsubr st(0), st(1)
fstp dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858a10]
fild dword ptr ds:[unk_c17048]
fld dword ptr ds:[unk_859524]
fmul st(0), st(1)
fld dword ptr ds:[unk_866b74]
fmul st(0), st(1)
fstp dword ptr [esp + 4]
fld dword ptr ds:[unk_859008]
fmul st(0), st(1)
fsubr dword ptr [esp + 4]
fstp dword ptr [esp + 010h]
fmul dword ptr ds:[unk_866b70]
fsubp st(1), st(0)
fld dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b8c]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_58a4b0:
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
inc eax
cmp eax, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
fmul dword ptr ds:[unk_858fe4]
fadd st(0), st(4)
fld st(0)
fsin
fxch st(1)
fcos
fld dword ptr ds:[fZero]
fmul st(0), st(1)
fadd st(0), st(2)
fmul dword ptr [esp + 8]
fadd st(0), st(5)
fadd dword ptr [esp + 0Ch]
fstp dword ptr [esp + eax*8 + 0Ch]
fxch st(1)
fmul dword ptr ds:[fZero]
fsubr st(0), st(1)
fmul dword ptr [esp + 010h]
fadd st(0), st(2)
fadd st(0), st(3)
fstp dword ptr [esp + eax*8 + 010h]
fstp st(0)
jl short loc_58a4b0
push 0FFh
fstp st(0)
push 0FFh
fstp st(0)
push 0FFh
fstp st(0)
push 0FFh
fstp st(0)
lea ecx, [esp + 020h]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 028h]
push eax
mov eax, dword ptr [esp + 030h]
push edx
mov edx, dword ptr [esp + 02Ch]
push eax
mov eax, dword ptr [esp + 024h]
push ecx
mov ecx, dword ptr [esp + 024h]
push edx
mov edx, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 034h]
push ecx
push edx
push eax
mov ecx, offset unk_bab20c
call near ptr _ZN9CSprite2d4DrawEffffffffRK5CRGBA
loc_58a556:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_58a5a8
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 4
je short loc_58a594
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 3
jne short loc_58a5a8
loc_58a594:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp word ptr [eax + 022h], 021Bh
jne short loc_58a5cc
loc_58a5a8:
push -1
call near ptr _Z13FindPlayerPedi
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
mov edx, dword ptr [ecx + eax*1 + 05A0h]
add esp, 4
cmp edx, 02Eh
jne near ptr loc_58a782
loc_58a5cc:
fild dword ptr ds:[unk_c17044]
push 064h
push 0Ah
push 0Ah
fmul dword ptr ds:[unk_859520]
push 0Ah
fld dword ptr ds:[unk_858a10]
lea ecx, [esp + 020h]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[g_blendDist_]
fsubr st(0), st(1)
fstp dword ptr [esp + 024h]
fild dword ptr ds:[unk_c17048]
fld dword ptr ds:[unk_859524]
fmul st(0), st(1)
fst dword ptr [esp + 014h]
fmul dword ptr ds:[unk_866b70]
fsubp st(1), st(0)
fst dword ptr [esp + 010h]
fstp dword ptr [esp + 030h]
fxch st(1)
fmul dword ptr ds:[unk_85862c]
fsubr st(0), st(1)
fstp dword ptr [esp + 02Ch]
fstp st(0)
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_866b74]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 028h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea edx, [esp + 018h]
push edx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 010h
test eax, eax
je short loc_58a676
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
je short loc_58a68c
lea eax, [ecx + 030h]
jmp short loc_58a68f
loc_58a676:
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 014h]
add esp, 4
test ecx, ecx
je short loc_58a68c
lea eax, [ecx + 030h]
jmp short loc_58a68f
loc_58a68c:
add eax, 4
loc_58a68f:
fld dword ptr [eax + 8]
fcom dword ptr ds:[unk_858a48]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fnstsw ax
test ah, 041h
fmul dword ptr ds:[unk_866b74]
fxch st(1)
jne short loc_58a6bb
fmul dword ptr ds:[unk_866c08]
jmp short loc_58a6c1
loc_58a6bb:
fmul dword ptr ds:[unk_858b4c]
loc_58a6c1:
mov eax, dword ptr ds:[_RwEngineInstance]
fmulp st(1), st(0)
push 0
push 1
fstp dword ptr [esp + 8]
call dword ptr [eax + 020h]
fild dword ptr ds:[unk_c17044]
mov ecx, dword ptr [esp + 8]
push ecx
fmul dword ptr ds:[unk_859520]
fld dword ptr ds:[unk_858a10]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858fe8]
fsubr dword ptr [esp + 014h]
fstp dword ptr [esp + 020h]
fild dword ptr ds:[unk_c17048]
fld dword ptr ds:[unk_859524]
fmul st(0), st(1)
fld dword ptr ds:[unk_866b74]
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
fmul dword ptr ds:[unk_866b70]
push edx
fsubr st(0), st(1)
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 020h]
fstp st(0)
call near ptr _max
fsubr dword ptr [esp + 020h]
add esp, 010h
push 0C8h
push 0C8h
fst dword ptr [esp + 028h]
push 0C8h
fld dword ptr [esp + 014h]
push 0C8h
fsub dword ptr ds:[unk_858c80]
lea ecx, [esp + 020h]
fstp dword ptr [esp + 02Ch]
fadd dword ptr ds:[unk_858ca0]
fstp dword ptr [esp + 028h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea eax, [esp + 018h]
push eax
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
loc_58a782:
fild dword ptr ds:[unk_c17044]
push 0FFh
push 0
push 0
fmul dword ptr ds:[unk_859520]
push 0
fld dword ptr ds:[unk_858a10]
lea ecx, [esp + 020h]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[unk_858b90]
fsubr st(0), st(1)
fstp dword ptr [esp + 024h]
fild dword ptr ds:[unk_c17048]
fld dword ptr ds:[unk_859524]
fmul st(0), st(1)
fst dword ptr [esp + 014h]
fmul dword ptr ds:[unk_866b70]
fsubr st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b90]
fsubr dword ptr [esp + 010h]
fstp dword ptr [esp + 030h]
fxch st(1)
fmul dword ptr ds:[unk_866b78]
fmul dword ptr ds:[unk_858b8c]
fadd st(0), st(1)
fstp dword ptr [esp + 02Ch]
fstp st(0)
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_866b74]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 028h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea ecx, [esp + 018h]
push ecx
mov ecx, offset unk_bab208
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fld dword ptr ds:[unk_858a10]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[unk_866b78]
fxch st(2)
fmul dword ptr ds:[unk_858b90]
fadd st(0), st(1)
fadd st(0), st(2)
fstp dword ptr [esp + 014h]
fild dword ptr ds:[unk_c17048]
fld dword ptr ds:[unk_859524]
fmul st(0), st(1)
fst dword ptr [esp + 4]
fmul dword ptr ds:[unk_866b70]
fsubr st(0), st(1)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fstp st(0)
fld dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b90]
db 0D8h,06Ch,024h,00h ; fsubr dword ptr [esp]
fstp dword ptr [esp + 020h]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
push 0FFh
push 0
push 0
fadd st(0), st(1)
push 0
lea ecx, [esp + 020h]
fstp dword ptr [esp + 02Ch]
fstp st(0)
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_866b74]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 028h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea edx, [esp + 018h]
push edx
mov ecx, offset unk_bab208
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
fild dword ptr ds:[unk_c17044]
push 0FFh
push 0
fmul dword ptr ds:[unk_859520]
push 0
fld dword ptr ds:[unk_858a10]
push 0
lea ecx, [esp + 020h]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[unk_858b90]
fsubr st(0), st(1)
fstp dword ptr [esp + 024h]
fild dword ptr ds:[unk_c17048]
fld dword ptr ds:[unk_859524]
fmul st(0), st(1)
fld dword ptr ds:[unk_866b70]
fmul st(0), st(1)
fsubr st(0), st(2)
fstp dword ptr [esp + 010h]
fld dword ptr ds:[unk_866b74]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b90]
fadd dword ptr [esp + 010h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 030h]
fstp st(0)
fxch st(1)
fmul dword ptr ds:[unk_866b78]
fmul dword ptr ds:[unk_858b8c]
fadd st(0), st(1)
fstp dword ptr [esp + 02Ch]
fstp st(0)
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 028h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea eax, [esp + 018h]
push eax
mov ecx, offset unk_bab208
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fld dword ptr ds:[unk_858a10]
push 0FFh
fmul st(0), st(1)
push 0
fld st(1)
push 0
fmul dword ptr ds:[unk_866b78]
push 0
fxch st(2)
lea ecx, [esp + 020h]
fmul dword ptr ds:[unk_858b90]
fadd st(0), st(1)
fadd st(0), st(2)
fstp dword ptr [esp + 024h]
fild dword ptr ds:[unk_c17048]
fld dword ptr ds:[unk_859524]
fmul st(0), st(1)
fld dword ptr ds:[unk_866b70]
fmul st(0), st(1)
fsubr st(0), st(2)
fstp dword ptr [esp + 010h]
fld dword ptr ds:[unk_866b74]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b90]
fadd dword ptr [esp + 010h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 030h]
fstp st(0)
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fadd st(0), st(1)
fstp dword ptr [esp + 02Ch]
fstp st(0)
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 028h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea ecx, [esp + 018h]
push ecx
mov ecx, offset unk_bab208
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
loc_58aa2a:
add esp, 034h
jmp near ptr _ZN6CRadar9DrawBlipsEf
loc_58aa32:
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
