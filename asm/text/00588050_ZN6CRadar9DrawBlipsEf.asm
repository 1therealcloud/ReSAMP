.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern _Pi:byte
extern _RwEngineInstance:byte
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerHeadingi:near
extern _Z17FindPlayerVehicleib:near
extern _Z29FindPlayerCentreOfWorldForMapi:near
extern _ZN11CHudColours7GetRGBAEh:near
extern _ZN11CTheScripts18bPlayerIsOffTheMapE:byte
extern _ZN4CPad23NewMouseControllerStateE:byte
extern _ZN4CPad6GetPadEi:near
extern _ZN5CGame8currAreaE:byte
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CRadar10LimitToMapEPfS0_:near
extern _ZN6CRadar12m_radarRangeE:byte
extern _ZN6CRadar13DrawCoordBlipEihif:near
extern _ZN6CRadar14DrawEntityBlipEihif:near
extern _ZN6CRadar15DisplayThisBlipEia:near
extern _ZN6CRadar15DrawRadarSpriteEtffh:near
extern _ZN6CRadar15LimitRadarPointER9CVector2D:near
extern _ZN6CRadar16vec2DRadarOriginE:byte
extern _ZN6CRadar18SetupAirstripBlipsEv:near
extern _ZN6CRadar20DrawYouAreHereSpriteEff:near
extern _ZN6CRadar23DrawRotatingRadarSpriteEP9CSprite2dffff5CRGBA:near
extern _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_:near
extern _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_:near
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern _ZNK10CPlayerPed8IsHiddenEv:near
extern __ftol2:near
extern fOne:byte
extern fRadarRotationCos:byte
extern fRadarRotationSin:byte
extern unk_858b34:byte
extern unk_859000:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_866ba4:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_ba67a1:byte
extern unk_ba67b8:byte
extern unk_ba67bc:byte
extern unk_ba67c0:byte
extern unk_ba6800:byte
extern unk_ba6804:byte
extern unk_ba6808:byte
extern unk_ba8310:byte
extern unk_ba8714:byte
extern unk_baa24c:byte
extern unk_baa258:byte
extern unk_baa26c:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN6CRadar9DrawBlipsEf
public loc_588195
public loc_5881d8
public loc_5881e5
public loc_5882e3
public loc_5882f0
public loc_588300
public loc_588310
public loc_58832e
public loc_58834e
public loc_588361
public loc_58837a
public loc_588381
public loc_588384
public loc_5883b0
public loc_5883fc
public loc_58840f
public loc_588419
public loc_5884f6
public loc_5884f8
public loc_588526
public loc_588532
public loc_58857d
public loc_58862c
public loc_58862e
public loc_588686
public loc_5886b9
public loc_5886f3
public loc_588708
public loc_58872a
public loc_58873d
public loc_588748
public loc_588768
public loc_588774
public loc_5887b4
public loc_5887bc
.text segment byte public use32 'CODE'
_ZN6CRadar9DrawBlipsEf:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 048h
fild dword ptr ds:[unk_c17048]
push ebx
fld dword ptr ds:[unk_859524]
push ebp
push esi
fmul st(0), st(1)
push edi
fmul dword ptr ds:[unk_858b34]
fld st(0)
call near ptr __ftol2
fxch st(1)
fsub st(0), st(1)
mov esi, eax
call near ptr __ftol2
fstp st(0)
fild dword ptr ds:[unk_c17044]
mov edi, eax
fld dword ptr ds:[unk_859520]
fmul st(0), st(1)
fmul dword ptr ds:[unk_858b34]
fld st(0)
call near ptr __ftol2
fxch st(1)
fsub st(0), st(1)
mov ebp, eax
call near ptr __ftol2
fstp st(0)
mov ebx, eax
call near ptr _ZN6CRadar18SetupAirstripBlipsEv
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
call dword ptr [edx + 020h]
lea eax, [esp + 05Ch]
push eax
lea ecx, [esp + 068h]
push ecx
mov dword ptr [esp + 064h], 0
mov dword ptr [esp + 068h], 0
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
mov al, byte ptr ds:[unk_ba67a1]
add esp, 038h
test al, al
jne short loc_588195
fld dword ptr ds:[_ZN6CRadar12m_radarRangeE]
mov edx, dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE]
fmul dword ptr ds:[unk_866ba4]
lea eax, [esp + 024h]
fadd dword ptr ds:[unk_baa24c]
push eax
lea ecx, [esp + 030h]
push ecx
fstp dword ptr [esp + 030h]
mov dword ptr [esp + 02Ch], edx
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea edx, [esp + 034h]
push edx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea eax, [esp + 038h]
push eax
lea ecx, [esp + 044h]
push ecx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
mov edx, dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 048h]
push 0FFh
push edx
push eax
push 4
call near ptr _ZN6CRadar15DrawRadarSpriteEtffh
add esp, 024h
jmp near ptr loc_5882e3
loc_588195:
mov al, byte ptr ds:[unk_ba67c0]
test al, al
je near ptr loc_5882e3
mov cl, byte ptr ds:[_ZN4CPad23NewMouseControllerStateE]
push 0
mov byte ptr [esp + 01Bh], cl
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr [esp + 01Bh]
add esp, 4
test al, al
jne short loc_5881d8
mov eax, dword ptr ds:[unk_ba6808]
cmp eax, esi
jle short loc_5881d8
cmp eax, edi
jge short loc_5881d8
mov eax, dword ptr ds:[unk_ba6804]
cmp eax, ebp
jle short loc_5881d8
cmp eax, ebx
jl short loc_5881e5
loc_5881d8:
mov al, byte ptr ds:[unk_ba6800]
test al, al
jne near ptr loc_5882e3
loc_5881e5:
fld dword ptr ds:[unk_ba67bc]
mov edx, dword ptr ds:[unk_ba67b8]
lea eax, [esp + 024h]
fstp dword ptr [esp + 028h]
push eax
lea ecx, [esp + 030h]
push ecx
mov dword ptr [esp + 02Ch], edx
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea edx, [esp + 034h]
push edx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea eax, [esp + 038h]
push eax
lea ecx, [esp + 044h]
push ecx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
lea edx, [esp + 04Ch]
push edx
lea eax, [esp + 04Ch]
push eax
call near ptr _ZN6CRadar10LimitToMapEPfS0_
fild dword ptr ds:[unk_c17044]
add esp, 01Ch
push 6
fmul dword ptr ds:[unk_859520]
lea ecx, [esp + 020h]
push ecx
mov ecx, offset HudColour
fmul dword ptr [esp + 03Ch]
fld dword ptr ds:[fOne]
mov dword ptr [esp + 05Ch], 0
fsubr st(0), st(1)
fstp dword ptr [esp + 050h]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 058h]
fild dword ptr ds:[unk_c17048]
fstp dword ptr [esp + 054h]
call near ptr _ZN11CHudColours7GetRGBAEh
push eax
lea edx, [esp + 04Ch]
push edx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
fild dword ptr ds:[unk_c17048]
add esp, 8
push 6
fmul dword ptr ds:[unk_859524]
lea eax, [esp + 020h]
push eax
mov ecx, offset HudColour
fmul dword ptr [esp + 040h]
fld dword ptr ds:[fOne]
mov dword ptr [esp + 050h], 0
fsubr st(0), st(1)
fstp dword ptr [esp + 05Ch]
fild dword ptr ds:[unk_c17044]
fstp dword ptr [esp + 058h]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 054h]
call near ptr _ZN11CHudColours7GetRGBAEh
push eax
lea ecx, [esp + 04Ch]
push ecx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
loc_5882e3:
mov byte ptr [esp + 01Ch], 1
jmp short loc_5882f0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5882f0:
mov ebx, dword ptr [esp + 01Ch]
mov byte ptr [esp + 018h], 1
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_588300:
mov ebp, dword ptr [esp + 018h]
xor esi, esi
mov edi, offset unk_ba8714
jmp short loc_588310
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_588310:
test byte ptr [edi + 1], 2
db 074h,06Eh ; je 0x588384
xor eax, eax
mov al, byte ptr [edi + 2]
shr eax, 2
and eax, 0Fh
dec eax
cmp eax, 7
db 077h,05Dh ; ja 0x588384
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x588748]
dd offset loc_588748
loc_58832e:
mov al, byte ptr [edi]
cmp al, 029h
je short loc_588384
movsx edx, al
push ebp
push edx
call near ptr _ZN6CRadar15DisplayThisBlipEia
add esp, 8
test al, al
je short loc_588384
push ebx
push esi
call near ptr _ZN6CRadar13DrawCoordBlipEihif
jmp short loc_588381
loc_58834e:
movsx eax, byte ptr [edi]
push ebp
push eax
call near ptr _ZN6CRadar15DisplayThisBlipEia
add esp, 8
test al, al
je short loc_588384
jmp short loc_58837a
loc_588361:
cmp byte ptr [esp + 018h], 3
jne short loc_588384
mov al, byte ptr ds:[_ZN11CTheScripts18bPlayerIsOffTheMapE]
test al, al
je short loc_58837a
mov al, byte ptr ds:[unk_ba67a1]
test al, al
jne short loc_588384
loc_58837a:
push ebx
push esi
call near ptr _ZN6CRadar14DrawEntityBlipEihif
loc_588381:
add esp, 8
loc_588384:
add edi, 028h
inc esi
cmp edi, offset unk_baa26c
db 07Ch,080h ; jl 0x588310
mov al, byte ptr [esp + 018h]
inc al
cmp al, 3
mov byte ptr [esp + 018h], al
db 0Fh,086h,05Eh,0FFh,0FFh,0FFh ; jbe 0x588300
xor ebp, ebp
mov edi, offset unk_ba8714
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5883b0:
test byte ptr [edi + 1], 2
db 074h,063h ; je 0x588419
mov al, byte ptr [edi + 2]
shr al, 2
and al, 0Fh
cmp al, 4
db 072h,057h ; jb 0x588419
cmp al, 5
db 077h,053h ; ja 0x588419
mov al, byte ptr [edi]
cmp al, 029h
db 075h,04Dh ; jne 0x588419
movsx esi, al
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
db 075h,024h ; jne 0x5883fc
push -1
call near ptr _Z13FindPlayerPedi
mov cl, byte ptr [eax + 02Fh]
add esp, 4
test cl, cl
db 075h,013h ; jne 0x5883fc
cmp esi, 03Fh
db 077h,021h ; ja 0x58840f
db 0Fh,0B6h,08Eh ; movzx ecx, byte ptr [esi + 0x588774]
dd offset loc_588774
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x588768]
dd offset loc_588768
loc_5883fc:
cmp esi, 034h
db 077h,018h ; ja 0x588419
db 0Fh,0B6h,096h ; movzx edx, byte ptr [esi + 0x5887bc]
dd offset loc_5887bc
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x5887b4]
dd offset loc_5887b4
loc_58840f:
push ebx
push ebp
call near ptr _ZN6CRadar13DrawCoordBlipEihif
add esp, 8
loc_588419:
add edi, 028h
inc ebp
cmp edi, offset unk_baa26c
db 07Ch,08Bh ; jl 0x5883b0
mov dl, byte ptr [esp + 01Ch]
test dl, dl
sete al
test al, al
mov byte ptr [esp + 01Ch], al
db 0Fh,084h,0B6h,0FEh,0FFh,0FFh ; je 0x5882f0
mov al, byte ptr ds:[unk_ba67a1]
test al, al
je near ptr loc_588526
lea eax, [esp + 03Ch]
push 0
push eax
call near ptr _Z29FindPlayerCentreOfWorldForMapi
fld dword ptr [esp + 044h]
fsub dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE]
mov al, byte ptr ds:[unk_ba67a1]
fld dword ptr [esp + 048h]
add esp, 8
test al, al
fsub dword ptr ds:[unk_baa24c]
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[_ZN6CRadar12m_radarRangeE]
fld st(0)
fmul st(0), st(3)
fstp dword ptr [esp + 024h]
fmul st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr ds:[fRadarRotationSin]
fmul st(0), st(1)
fld dword ptr ds:[fRadarRotationCos]
fmul dword ptr [esp + 024h]
faddp st(1), st(0)
fstp dword ptr [esp + 02Ch]
fmul dword ptr ds:[fRadarRotationCos]
fld dword ptr ds:[fRadarRotationSin]
fmul dword ptr [esp + 024h]
fsubp st(1), st(0)
fstp dword ptr [esp + 030h]
jne short loc_5884f8
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_5884f6
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 02Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 030h]
fmul st(0), st(1)
fstp dword ptr [esp + 030h]
loc_5884f6:
fstp st(0)
loc_5884f8:
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 038h]
push edx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 03Ch]
push eax
push ecx
call near ptr _ZN6CRadar20DrawYouAreHereSpriteEff
mov al, byte ptr ds:[unk_ba67a1]
add esp, 010h
test al, al
jne near ptr loc_58873d
loc_588526:
xor esi, esi
mov edi, offset _ZN6CWorld7PlayersE
mov ebx, 021Bh
loc_588532:
push esi
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je near ptr loc_58872a
push 0
push esi
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_58857d
push 0
push esi
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 4
jne short loc_58857d
push 0
push esi
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp word ptr [eax + 022h], bx
jne near ptr loc_58872a
loc_58857d:
lea edx, [esp + 048h]
push 0
push edx
call near ptr _Z29FindPlayerCentreOfWorldForMapi
fld dword ptr [esp + 050h]
fsub dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE]
mov al, byte ptr ds:[unk_ba67a1]
fld dword ptr [esp + 054h]
add esp, 8
test al, al
fsub dword ptr ds:[unk_baa24c]
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[_ZN6CRadar12m_radarRangeE]
fld st(0)
fmul st(0), st(3)
fstp dword ptr [esp + 03Ch]
fmul st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr ds:[fRadarRotationSin]
fmul st(0), st(1)
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[fRadarRotationCos]
faddp st(1), st(0)
fstp dword ptr [esp + 02Ch]
fmul dword ptr ds:[fRadarRotationCos]
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[fRadarRotationSin]
fsubp st(1), st(0)
fstp dword ptr [esp + 030h]
jne short loc_58862e
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_58862c
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 02Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 030h]
fmul st(0), st(1)
fstp dword ptr [esp + 030h]
loc_58862c:
fstp st(0)
loc_58862e:
lea eax, [esp + 02Ch]
push eax
lea ecx, [esp + 038h]
push ecx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
push esi
call near ptr _Z17FindPlayerHeadingi
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [edi]
add esp, 0Ch
call near ptr _ZNK10CPlayerPed8IsHiddenEv
test al, al
push 0FFh
je short loc_588686
push 050h
push 032h
push 032h
lea ecx, [esp + 030h]
call near ptr _ZN5CRGBAC2Ehhhh
mov dl, byte ptr [eax]
mov cl, byte ptr [eax + 1]
mov byte ptr [esp + 018h], dl
mov dl, byte ptr [eax + 2]
mov al, byte ptr [eax + 3]
mov byte ptr [esp + 019h], cl
mov byte ptr [esp + 01Ah], dl
mov byte ptr [esp + 01Bh], al
jmp short loc_5886b9
loc_588686:
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 034h]
call near ptr _ZN5CRGBAC2Ehhhh
mov cl, byte ptr [eax]
mov dl, byte ptr [eax + 1]
mov byte ptr [esp + 018h], cl
mov cl, byte ptr [eax + 2]
mov byte ptr [esp + 019h], dl
mov dl, byte ptr [eax + 3]
mov byte ptr [esp + 01Ah], cl
mov byte ptr [esp + 01Bh], dl
loc_5886b9:
movzx eax, byte ptr ds:[unk_b6f081]
fild dword ptr ds:[unk_c17044]
imul eax, eax, 0238h
fmul dword ptr ds:[unk_859520]
cmp word ptr [eax + unk_b6f1a8], 1
fmul dword ptr ds:[unk_859000]
jne short loc_5886f3
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fadd dword ptr ds:[_Pi]
jmp short loc_588708
loc_5886f3:
call near ptr __ftol2
fld dword ptr ds:[unk_ba8310]
fadd dword ptr ds:[_Pi]
fsubr dword ptr [esp + 01Ch]
loc_588708:
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 038h]
push ecx
push eax
push eax
mov eax, dword ptr [esp + 040h]
push ecx
fstp dword ptr [esp]
push edx
push eax
push offset unk_baa258
call near ptr _ZN6CRadar23DrawRotatingRadarSpriteEP9CSprite2dffff5CRGBA
add esp, 01Ch
loc_58872a:
add edi, 0190h
inc esi
cmp edi, offset _ZN6CWorld11ms_aSectorsE
jl near ptr loc_588532
loc_58873d:
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_588748:
dd offset loc_58834e
dd offset loc_58834e
dd offset loc_58834e
dd offset loc_58832e
dd offset loc_58832e
dd offset loc_588361
dd offset loc_58834e
dd offset loc_588361
loc_588768:
dd offset loc_58840f
dd offset loc_588419
dd offset loc_58840f
loc_588774:
db 00h,00h,00h,00h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,02h,02h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,02h
db 02h,01h,01h,01h,01h,01h,01h,01h,01h,02h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,02h,02h,01h,01h,01h,01h,01h,01h
loc_5887b4:
dd offset loc_58840f
dd offset loc_588419
loc_5887bc:
db 00h,00h,00h,00h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,00h,01h,01h,01h,01h,00h,01h,01h,00h,01h,01h,01h
db 01h,01h,01h,01h,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
