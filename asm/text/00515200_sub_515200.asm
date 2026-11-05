.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _Z17FindPlayerVehicleib:near
extern _ZN4CCam4InitEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _minusPi:byte
extern _twoPi:byte
extern fZero:byte
extern unk_858fe4:byte
extern unk_8631dc:byte
extern unk_8631e0:byte
extern unk_8cccbc:byte
extern unk_8cccc0:byte
extern unk_8cccc4:byte
extern unk_8cccc8:byte
extern unk_8ccccc:byte
extern unk_b70044:byte
public sub_515200
public loc_51528a
public loc_5152cf
public loc_515315
public loc_5153cb
public loc_5153fb
public loc_515417
public loc_515440
public loc_515493
public loc_51549e
public loc_5154f0
public loc_515503
public loc_515510
public loc_515523
public loc_51554e
public loc_515556
public loc_51556c
public loc_515582
public loc_5155ae
public loc_5155c8
public loc_5155db
public loc_5155ee
public loc_515603
public loc_51562e
public loc_51563a
public loc_515643
public loc_515675
public loc_51569b
public loc_5156bf
public loc_5156df
public loc_51570a
public loc_515729
public loc_515760
public loc_51576c
public loc_5157ae
public loc_5157d8
public loc_5157f0
public loc_515808
public loc_51580d
public loc_51582c
public loc_515847
public loc_5158cd
public loc_515946
public loc_515a0a
public loc_515b0c
public loc_515b33
public loc_515b64
public loc_515b80
.text segment byte public use32 'CODE'
sub_515200:
push ecx
push ebx
push esi
mov esi, ecx
movzx eax, byte ptr [esi + 059h]
imul eax, eax, 0238h
mov dx, word ptr [eax + esi*1 + 0180h]
lea ecx, [eax + esi*1]
mov byte ptr [esi + 03Bh], 0
mov byte ptr [esi + 037h], 0
mov dword ptr [esi + 0C10h], 03E800000h
mov dword ptr [esi + 0C14h], 03F400000h
mov ax, word ptr [ecx + 0180h]
db 066h,03Dh,07h,00h ; cmp ax, 7
mov word ptr [esp + 8], dx
je short loc_51528a
db 066h,03Dh,08h,00h ; cmp ax, 8
je short loc_51528a
db 066h,03Dh,033h,00h ; cmp ax, 0x33
je short loc_51528a
db 066h,03Dh,022h,00h ; cmp ax, 0x22
je short loc_51528a
db 066h,03Dh,027h,00h ; cmp ax, 0x27
je short loc_51528a
db 066h,03Dh,028h,00h ; cmp ax, 0x28
je short loc_51528a
db 066h,03Dh,034h,00h ; cmp ax, 0x34
je short loc_51528a
db 066h,03Dh,02Ah,00h ; cmp ax, 0x2a
je short loc_51528a
db 066h,03Dh,02Bh,00h ; cmp ax, 0x2b
je short loc_51528a
db 066h,03Dh,02Dh,00h ; cmp ax, 0x2d
je short loc_51528a
db 066h,03Dh,02Eh,00h ; cmp ax, 0x2e
je short loc_51528a
db 066h,03Dh,029h,00h ; cmp ax, 0x29
jne short loc_5152cf
loc_51528a:
mov eax, dword ptr [esi + 0958h]
mov dl, byte ptr [eax + 036h]
and dl, 7
cmp dl, 3
jne short loc_5152cf
mov eax, dword ptr [ecx + 0308h]
mov ecx, dword ptr [ecx + 0304h]
push eax
push ecx
call near ptr _ZN8CGeneral11GetATanOfXYEff
fsub dword ptr ds:[unk_858fe4]
mov edx, dword ptr [esi + 0958h]
add esp, 8
fst dword ptr [edx + 0558h]
mov eax, dword ptr [esi + 0958h]
fstp dword ptr [eax + 055Ch]
loc_5152cf:
movzx ecx, byte ptr [esi + 059h]
imul ecx, ecx, 0238h
lea edx, [ecx + esi*1 + 02C8h]
lea eax, [esi + 0860h]
mov ecx, dword ptr [eax]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
movzx ecx, byte ptr [esi + 059h]
imul ecx, ecx, 0238h
lea eax, [ecx + esi*1 + 0390h]
mov ecx, dword ptr [eax]
xor ebx, ebx
cmp ecx, ebx
je short loc_515315
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_515315:
movzx edx, byte ptr [esi + 059h]
mov eax, dword ptr [esi + 0958h]
imul edx, edx, 0238h
mov dword ptr [edx + esi*1 + 0390h], eax
movzx ecx, byte ptr [esi + 059h]
imul ecx, ecx, 0238h
push ebp
lea eax, [ecx + esi*1 + 0390h]
mov ecx, dword ptr [eax]
push edi
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
movzx edx, byte ptr [esi + 059h]
imul edx, edx, 0238h
lea ecx, [edx + esi*1 + 02D4h]
lea eax, [esi + 086Ch]
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
movzx ecx, byte ptr [esi + 059h]
imul ecx, ecx, 0238h
mov bp, word ptr [esp + 018h]
lea edx, [ecx + esi*1 + 02E0h]
lea eax, [esi + 0878h]
mov ecx, dword ptr [eax]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
movzx ecx, byte ptr [esi + 059h]
mov dl, byte ptr [esi + 02Ch]
imul ecx, ecx, 0238h
movsx eax, bp
add eax, -3
cmp eax, 031h
mov byte ptr [ecx + esi*1 + 0176h], dl
db 0Fh,087h,046h,02h,00h,00h ; ja 0x515603
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x515b80]
dd offset loc_515b80
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x515b64]
dd offset loc_515b64
loc_5153cb:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_5153fb
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov edi, dword ptr [eax + 014h]
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
fld dword ptr [ecx + 010h]
add esp, 010h
fld dword ptr [edi + 014h]
jmp short loc_515417
loc_5153fb:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + _ZN6CWorld7PlayersE]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 010h]
fld dword ptr [eax + 014h]
loc_515417:
fpatan
movzx edx, byte ptr [esi + 059h]
imul edx, edx, 0238h
fstp dword ptr [edx + esi*1 + 0230h]
movzx eax, byte ptr [esi + 059h]
imul eax, eax, 0238h
mov dword ptr [eax + esi*1 + 0220h], ebx
jmp near ptr loc_515603
loc_515440:
mov al, byte ptr [esi + 028h]
test al, al
je short loc_515493
movzx ecx, byte ptr [esi + 059h]
imul ecx, ecx, 0238h
mov edx, dword ptr [ecx + esi*1 + 0308h]
lea eax, [ecx + esi*1]
mov eax, dword ptr [eax + 0304h]
push edx
push eax
call near ptr _ZN8CGeneral11GetATanOfXYEff
movzx ecx, byte ptr [esi + 059h]
fadd dword ptr ds:[_Pi]
imul ecx, ecx, 0238h
add esp, 8
fstp dword ptr [ecx + esi*1 + 0230h]
movzx edx, byte ptr [esi + 059h]
imul edx, edx, 0238h
mov dword ptr [edx + esi*1 + 0210h], ebx
loc_515493:
mov al, byte ptr [esi + 035h]
test al, al
je short loc_51549e
mov byte ptr [esi + 01Bh], 1
loc_51549e:
movzx eax, byte ptr [esi + 059h]
imul eax, eax, 0238h
add eax, esi
cmp word ptr [eax + 0180h], 012h
jne near ptr loc_515603
mov byte ptr [esi + 037h], 1
mov ecx, dword ptr [eax + 0308h]
mov edx, dword ptr [eax + 0304h]
push ecx
push edx
call near ptr _ZN8CGeneral11GetATanOfXYEff
fld dword ptr ds:[fZero]
fcom dword ptr ds:[_Pi]
add esp, 8
fnstsw ax
test ah, 041h
jne short loc_515503
jmp short loc_5154f0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_5154f0:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_5154f0
loc_515503:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_515523
loc_515510:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_515510
loc_515523:
fabs
fcomp dword ptr ds:[unk_858fe4]
fnstsw ax
test ah, 041h
jne short loc_51554e
movzx eax, byte ptr [esi + 059h]
fadd dword ptr ds:[unk_8631e0]
imul eax, eax, 0238h
fstp dword ptr [eax + esi*1 + 0210h]
jmp near ptr loc_515603
loc_51554e:
fadd dword ptr ds:[unk_8631dc]
jmp short loc_5155c8
loc_515556:
movzx edx, byte ptr [esi + 059h]
imul edx, edx, 0238h
mov dword ptr [edx + esi*1 + 0234h], ebx
jmp near ptr loc_515603
loc_51556c:
movzx eax, byte ptr [esi + 059h]
imul eax, eax, 0238h
mov dword ptr [eax + esi*1 + 0234h], ebx
jmp near ptr loc_515603
loc_515582:
cmp byte ptr [esi + 02Bh], 1
jne short loc_515603
mov al, byte ptr [esi + 028h]
test al, al
jne short loc_515603
movzx ecx, byte ptr [esi + 059h]
imul ecx, ecx, 0238h
lea eax, [ecx + esi*1]
mov byte ptr [esi + 037h], 1
xor bl, bl
cmp word ptr [eax + 0180h], 0Fh
jne short loc_5155ae
mov bl, 1
loc_5155ae:
mov edx, dword ptr [eax + 0308h]
mov eax, dword ptr [eax + 0304h]
push edx
push eax
call near ptr _ZN8CGeneral11GetATanOfXYEff
add esp, 8
test bl, bl
je short loc_5155db
loc_5155c8:
movzx ecx, byte ptr [esi + 059h]
imul ecx, ecx, 0238h
fstp dword ptr [ecx + esi*1 + 0210h]
jmp short loc_515603
loc_5155db:
movzx edx, byte ptr [esi + 059h]
imul edx, edx, 0238h
fstp dword ptr [edx + esi*1 + 0210h]
jmp short loc_515603
loc_5155ee:
movzx eax, byte ptr [esi + 059h]
imul eax, eax, 0238h
mov dword ptr [eax + esi*1 + 0220h], 03E860A92h
loc_515603:
movzx ecx, byte ptr [esi + 059h]
imul ecx, ecx, 0238h
mov edx, dword ptr [ecx + esi*1 + 0230h]
lea eax, [ecx + esi*1]
mov cx, word ptr [eax + 0180h]
cmp cx, 4
mov dword ptr [esp + 018h], edx
jne short loc_51562e
cmp bp, 012h
je short loc_51563a
loc_51562e:
cmp cx, 012h
jne short loc_515643
cmp bp, 4
jne short loc_515643
loc_51563a:
mov word ptr [eax + 0180h], bp
jmp short loc_515675
loc_515643:
lea ecx, [eax + 0174h]
call near ptr _ZN4CCam4InitEv
fld dword ptr [esp + 018h]
movzx eax, byte ptr [esi + 059h]
imul eax, eax, 0238h
mov word ptr [eax + esi*1 + 0180h], bp
movzx ecx, byte ptr [esi + 059h]
imul ecx, ecx, 0238h
fstp dword ptr [ecx + esi*1 + 0230h]
loc_515675:
mov eax, dword ptr [esp + 010h]
mov ecx, 0546h
xor bl, bl
cmp bp, 0Bh
mov dword ptr [esi + 07Ch], ecx
jne short loc_51569b
db 066h,03Dh,01Ch,00h ; cmp ax, 0x1c
jne short loc_5156df
mov dword ptr [esi + 07Ch], 0708h
jmp near ptr loc_515847
loc_51569b:
cmp bp, 012h
jne short loc_5156df
db 066h,03Dh,01Ch,00h ; cmp ax, 0x1c
je short loc_5156bf
db 066h,03Dh,04h,00h ; cmp ax, 4
je short loc_5156bf
db 066h,03Dh,0Bh,00h ; cmp ax, 0xb
je short loc_5156bf
db 066h,03Dh,023h,00h ; cmp ax, 0x23
je short loc_5156bf
db 066h,03Dh,035h,00h ; cmp ax, 0x35
jne short loc_5156df
loc_5156bf:
mov dword ptr [esi + 0C10h], 03DCCCCCDh
mov dword ptr [esi + 0C14h], 03F666666h
mov dword ptr [esi + 07Ch], 02EEh
jmp near ptr loc_515847
loc_5156df:
db 066h,03Dh,023h,00h ; cmp ax, 0x23
jne short loc_51570a
mov edx, dword ptr ds:[unk_8ccccc]
mov eax, dword ptr ds:[unk_8cccc8]
mov ecx, dword ptr ds:[unk_8cccc4]
mov dword ptr [esi + 0C10h], edx
mov dword ptr [esi + 0C14h], eax
mov dword ptr [esi + 07Ch], ecx
jmp near ptr loc_515847
loc_51570a:
db 066h,03Dh,0Fh,00h ; cmp ax, 0xf
jne short loc_515729
mov dword ptr [esi + 0C10h], 03D4CCCCDh
mov dword ptr [esi + 0C14h], 03F733333h
jmp near ptr loc_515847
loc_515729:
mov dl, byte ptr [esi + 027h]
test dl, dl
je short loc_515760
cmp bp, 4
jne short loc_515760
db 066h,03Dh,012h,00h ; cmp ax, 0x12
jne near ptr loc_5157f0
mov dword ptr [esi + 07Ch], 0320h
mov dword ptr [esi + 0C10h], 03CA3D70Ah
mov dword ptr [esi + 0C14h], 03F7AE148h
jmp near ptr loc_515847
loc_515760:
cmp bp, 012h
je short loc_51576c
cmp bp, 016h
jne short loc_5157ae
loc_51576c:
db 066h,03Dh,027h,00h ; cmp ax, 0x27
je near ptr loc_51582c
db 066h,03Dh,028h,00h ; cmp ax, 0x28
je near ptr loc_51582c
db 066h,03Dh,034h,00h ; cmp ax, 0x34
je near ptr loc_51582c
db 066h,03Dh,029h,00h ; cmp ax, 0x29
je near ptr loc_51582c
db 066h,03Dh,02Ah,00h ; cmp ax, 0x2a
je near ptr loc_51582c
db 066h,03Dh,02Bh,00h ; cmp ax, 0x2b
je near ptr loc_51582c
db 066h,03Dh,02Eh,00h ; cmp ax, 0x2e
je short loc_51582c
loc_5157ae:
cmp bp, 035h
jne short loc_5157d8
mov edx, dword ptr ds:[unk_b70044]
mov eax, dword ptr ds:[unk_8cccc0]
mov ecx, dword ptr ds:[unk_8cccbc]
mov dword ptr [esi + 0C10h], edx
mov dword ptr [esi + 0C14h], eax
mov dword ptr [esi + 07Ch], ecx
mov bl, 1
jmp short loc_515847
loc_5157d8:
cmp bp, 4
je short loc_5157f0
cmp bp, 01Ch
je short loc_5157f0
cmp bp, 0Bh
je short loc_5157f0
cmp bp, 023h
jne short loc_515808
loc_5157f0:
db 066h,03Dh,01Ch,00h ; cmp ax, 0x1c
je short loc_51580d
db 066h,03Dh,04h,00h ; cmp ax, 4
je short loc_51580d
db 066h,03Dh,0Bh,00h ; cmp ax, 0xb
je short loc_51580d
db 066h,03Dh,035h,00h ; cmp ax, 0x35
je short loc_51580d
loc_515808:
mov dword ptr [esi + 07Ch], ecx
jmp short loc_515847
loc_51580d:
mov dword ptr [esi + 0C10h], 03DCCCCCDh
mov dword ptr [esi + 0C14h], 03F666666h
mov dword ptr [esi + 07Ch], 015Eh
mov bl, 1
jmp short loc_515847
loc_51582c:
mov dword ptr [esi + 0C10h], 0
mov dword ptr [esi + 0C14h], 03F800000h
mov dword ptr [esi + 07Ch], 1
loc_515847:
mov al, byte ptr [esi + 04Fh]
test al, al
mov byte ptr [esi + 058h], 1
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 078h], edx
mov byte ptr [esi + 057h], 1
je short loc_5158cd
lea eax, [esi + 0914h]
mov edx, dword ptr [eax]
lea ecx, [esi + 0890h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
lea ecx, [esi + 0920h]
mov eax, dword ptr [ecx]
lea edx, [esi + 089Ch]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
lea edx, [esi + 092Ch]
mov ecx, dword ptr [edx]
lea eax, [esi + 08A8h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esi + 0104h]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esi + 0100h]
mov dword ptr [esi + 011Ch], eax
mov dword ptr [esi + 0118h], ecx
jmp short loc_515946
loc_5158cd:
movzx edx, byte ptr [esi + 059h]
imul edx, edx, 0238h
lea eax, [edx + esi*1]
lea ecx, [eax + 0310h]
mov edi, dword ptr [ecx]
lea edx, [esi + 0890h]
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], edi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
lea edx, [eax + 02BCh]
mov edi, dword ptr [edx]
lea ecx, [esi + 089Ch]
mov dword ptr [ecx], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
lea ecx, [eax + 0328h]
mov edi, dword ptr [ecx]
lea edx, [esi + 08A8h]
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], edi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [eax + 0218h]
mov dword ptr [esi + 011Ch], edx
mov eax, dword ptr [eax + 0214h]
mov dword ptr [esi + 0118h], eax
loc_515946:
movzx ecx, byte ptr [esi + 059h]
mov dl, byte ptr [esi + 02Ch]
imul ecx, ecx, 0238h
mov byte ptr [ecx + esi*1 + 0176h], dl
movzx eax, byte ptr [esi + 059h]
mov edx, dword ptr [esi + 0860h]
imul eax, eax, 0238h
lea ecx, [eax + esi*1 + 02C8h]
mov dword ptr [ecx], edx
mov eax, dword ptr [esi + 0864h]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esi + 0868h]
mov dword ptr [ecx + 8], edx
movzx eax, byte ptr [esi + 059h]
mov edx, dword ptr [esi + 086Ch]
imul eax, eax, 0238h
lea ecx, [eax + esi*1 + 02D4h]
mov dword ptr [ecx], edx
mov eax, dword ptr [esi + 0870h]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esi + 0874h]
mov dword ptr [ecx + 8], edx
movzx eax, byte ptr [esi + 059h]
mov edx, dword ptr [esi + 0878h]
imul eax, eax, 0238h
lea ecx, [eax + esi*1 + 02E0h]
mov dword ptr [ecx], edx
mov eax, dword ptr [esi + 087Ch]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esi + 0880h]
mov dword ptr [ecx + 8], edx
movzx eax, byte ptr [esi + 059h]
imul eax, eax, 0238h
mov word ptr [eax + esi*1 + 0180h], bp
movzx ecx, byte ptr [esi + 059h]
imul ecx, ecx, 0238h
lea eax, [ecx + esi*1 + 0390h]
mov ecx, dword ptr [eax]
test ecx, ecx
je short loc_515a0a
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_515a0a:
movzx edx, byte ptr [esi + 059h]
mov eax, dword ptr [esi + 0958h]
imul edx, edx, 0238h
mov dword ptr [edx + esi*1 + 0390h], eax
movzx ecx, byte ptr [esi + 059h]
imul ecx, ecx, 0238h
lea eax, [ecx + esi*1 + 0390h]
mov ecx, dword ptr [eax]
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
movzx eax, byte ptr [esi + 059h]
mov byte ptr [esi + 058h], 1
imul eax, eax, 0238h
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 078h], edx
mov byte ptr [esi + 057h], 1
mov ecx, dword ptr [eax + esi*1 + 0228h]
mov dword ptr [esi + 0170h], ecx
add eax, esi
lea edx, [eax + 0298h]
mov edi, dword ptr [edx]
lea ecx, [esi + 08B4h]
mov dword ptr [ecx], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
lea ecx, [eax + 02A4h]
mov edi, dword ptr [ecx]
lea edx, [esi + 08C0h]
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], edi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
lea edx, [eax + 02B0h]
mov edi, dword ptr [edx]
lea ecx, [esi + 08CCh]
mov dword ptr [ecx], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [eax + 01B4h]
mov dword ptr [esi + 0F8h], ecx
mov edx, dword ptr [eax + 01B8h]
mov dword ptr [esi + 0108h], edx
mov eax, dword ptr [eax + 01E8h]
mov dword ptr [esi + 0114h], eax
mov al, byte ptr [esi + 02Bh]
test al, al
pop edi
pop ebp
jne short loc_515b33
cmp byte ptr [esi + 050h], 1
jne short loc_515b0c
mov ecx, dword ptr [esi + 0C24h]
mov edx, dword ptr [esi + 0C28h]
mov eax, dword ptr [esi + 0C2Ch]
mov dword ptr [esi + 0C10h], ecx
mov dword ptr [esi + 0C14h], edx
mov dword ptr [esi + 07Ch], eax
loc_515b0c:
mov ecx, dword ptr [esi + 07Ch]
mov edx, dword ptr [esi + 0C10h]
mov eax, dword ptr [esi + 0C14h]
mov dword ptr [esi + 080h], ecx
mov dword ptr [esi + 0C18h], edx
mov dword ptr [esi + 0C1Ch], eax
pop esi
pop ebx
pop ecx
ret 4
loc_515b33:
neg bl
mov dword ptr [esi + 0C18h], 0
mov dword ptr [esi + 0C1Ch], 03F800000h
sbb ebx, ebx
and ebx, 0FFFFFF06h
add ebx, 0258h
mov dword ptr [esi + 080h], ebx
pop esi
pop ebx
pop ecx
ret 4
nop
loc_515b64:
dd offset loc_515556
dd offset loc_515440
dd offset loc_5153cb
dd offset loc_515582
dd offset loc_51556c
dd offset loc_5155ee
dd offset loc_515603
loc_515b80:
db 00h,01h,06h,06h,02h,02h,06h,06h,06h,06h,06h,06h,06h,06h,06h,03h
db 06h,06h,06h,04h,06h,06h,06h,06h,06h,06h,05h,06h,06h,06h,06h,02h
db 06h,06h,06h,06h,02h,02h,02h,02h,02h,06h,02h,02h,06h,06h,06h,06h
db 02h,02h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
