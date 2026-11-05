.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9RasterCreate:near
extern _RwEngineInstance:byte
extern _RwImageCreateResample:near
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z12RwStreamSkipP8RwStreamj:near
extern _Z13RwImageCreateiii:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z14RwRasterCreateiiii:near
extern _Z14RwRasterUnlockP8RwRaster:near
extern _Z20RwRasterGetNumLevelsP8RwRaster:near
extern _Z20RwRasterSetFromImageP8RwRasterP7RwImage:near
extern _Z21RwImageAllocatePixelsP7RwImage:near
extern __RwD3D9RasterExtOffset:byte
extern __RwD3DDevice:byte
extern __rwD3D9CheckRasterSize:near
extern __rwD3D9CheckValidCubeTextureFormat:near
extern __rwD3D9CheckValidTextureFormat:near
extern __rwD3D9PixelFormatInfo:byte
extern sub_81e720:near
extern sub_81ea70:near
extern sub_81edc0:near
extern unk_b4e7e1:byte
extern unk_b4e7e3:byte
extern unk_c9bf44:byte
public sub_81f360
public loc_81f3f2
public loc_81f3f4
public loc_81f431
public loc_81f44b
public loc_81f4a6
public loc_81f4ac
public loc_81f4cf
public loc_81f4d4
public loc_81f4fe
public loc_81f513
public loc_81f533
public loc_81f543
public loc_81f572
public loc_81f594
public loc_81f5a5
public loc_81f5bc
public loc_81f5e2
public loc_81f636
public loc_81f654
public loc_81f678
public loc_81f686
public loc_81f6a8
public loc_81f721
public loc_81f75a
public loc_81f77e
public loc_81f7a4
public loc_81f7f3
public loc_81f855
public loc_81f85a
public loc_81f888
public loc_81f8ab
public loc_81f8bc
public loc_81f8dc
public loc_81f8fc
public loc_81f922
public loc_81f944
public loc_81f9bf
public loc_81f9f4
public loc_81fa26
public loc_81fa4e
public loc_81fa72
public loc_81faed
public loc_81faf5
public loc_81fafc
public loc_81fb25
public loc_81fb42
public loc_81fb5f
public loc_81fb7a
public loc_81fb97
public loc_81fbae
public loc_81fbb5
public loc_81fbc3
public loc_81fbee
public loc_81fbf7
public loc_81fc20
public loc_81fc41
public loc_81fc4a
public loc_81fc67
public loc_81fcd3
public loc_81fcf1
public loc_81fd0a
public loc_81fd23
public loc_81fd37
public loc_81fd4c
public loc_81fd50
public loc_81fd8b
public loc_81fdb9
public loc_81fdcb
public loc_81fddd
public loc_81fde1
public loc_81fdf4
public loc_81fdff
public loc_81fe19
public loc_81fe23
public loc_81fe35
public loc_81fe5e
public loc_81fe85
public loc_81fe90
public loc_81fe9c
public loc_81feb5
public loc_81fed0
public loc_81fee0
public loc_81fee2
public loc_81ff06
public loc_81ff24
public loc_81ff7d
public loc_81ff9f
public loc_81ffbf
public loc_81ffd0
public loc_81ffd4
public loc_81ffd8
public loc_82001c
public loc_82003c
public loc_820043
public loc_820047
public loc_820051
public loc_82005d
public loc_820067
public loc_820081
public loc_8200a1
public loc_8200b1
public loc_8200c2
public loc_8200d7
public loc_8200e8
public loc_8200ff
public loc_820108
public loc_82011d
public loc_82012c
public loc_82013a
public loc_820148
public loc_82015b
public loc_82015e
public loc_820162
public loc_820168
public loc_82016b
public loc_8201b2
public loc_8201c2
public loc_8201cf
public loc_82020d
public loc_820242
public loc_82026d
public loc_820285
public loc_8202a1
public loc_8202ba
public loc_8202cd
public loc_8202f3
public loc_820307
public loc_82031d
public loc_820352
public loc_820394
public loc_8203a7
public loc_8203cb
public loc_8203df
public loc_820424
public loc_820435
public loc_82045c
public loc_820478
public loc_8204a1
public loc_8204b2
public loc_8204e2
public loc_8204fe
public loc_820527
public loc_820538
public loc_820564
public loc_820578
public loc_8205a8
public loc_8205c4
public loc_8205de
public loc_8205ef
public loc_820618
public loc_820634
public loc_820661
public loc_820672
public loc_82067f
public loc_820683
public loc_8206ad
public loc_8206c9
public loc_82070a
public loc_82071b
public loc_82074f
public loc_82076b
public loc_82078e
public loc_8207aa
public loc_8207c4
public loc_8207d5
public loc_820808
public loc_820824
public loc_820851
public loc_820862
public loc_820896
public loc_8208b2
public loc_8208db
public loc_8208f7
public loc_82090d
public loc_82091e
public loc_820951
public loc_820968
public loc_820987
public loc_8209c0
public loc_8209d4
public loc_8209ec
.text segment byte public use32 'CODE'
sub_81f360:
sub esp, 0E0h
lea eax, [esp + 0BCh]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 0F0h]
push edi
push 4
push eax
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 4
jne near ptr loc_8201c2
cmp dword ptr [esp + 0CCh], 020534444h
jne near ptr loc_8201c2
lea ecx, [esp + 024h]
push 07Ch
push ecx
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 07Ch
jne near ptr loc_8201c2
mov eax, dword ptr [esp + 028h]
test eax, 01007h
je near ptr loc_8201c2
shr eax, 2
and eax, 08000h
mov ebx, eax
mov al, byte ptr [esp + 08Ch]
test al, 8
mov dword ptr [esp + 020h], ebx
je short loc_81f3f2
mov eax, dword ptr [esp + 090h]
test ah, 0FEh
je short loc_81f3f2
mov ebp, 1
jmp short loc_81f3f4
loc_81f3f2:
xor ebp, ebp
loc_81f3f4:
mov eax, dword ptr [esp + 070h]
mov dword ptr [esp + 010h], ebp
cmp eax, 4
mov ecx, 0FFh
jne near ptr loc_81f572
test ebp, ebp
je short loc_81f431
mov edx, dword ptr [esp + 074h]
push edx
call near ptr __rwD3D9CheckValidCubeTextureFormat
mov edi, eax
add esp, 4
neg edi
sbb edi, edi
inc edi
je short loc_81f44b
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0E0h
ret
loc_81f431:
mov eax, dword ptr [esp + 074h]
push eax
call near ptr __rwD3D9CheckValidTextureFormat
mov edi, eax
add esp, 4
neg edi
sbb edi, edi
inc edi
jne near ptr loc_81ffd0
loc_81f44b:
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 030h]
mov ecx, ebx
or cl, 084h
push ecx
push 0
push edx
push eax
call near ptr _Z14RwRasterCreateiiii
mov esi, eax
add esp, 010h
test esi, esi
je near ptr loc_8201c2
mov al, byte ptr [esi + 021h]
and al, 07Fh
mov byte ptr [esi + 021h], al
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
mov edx, dword ptr [esp + 074h]
lea eax, [ecx + esi*1]
mov dword ptr [eax + 018h], edx
mov ecx, dword ptr [esp + 074h]
cmp ecx, 031545844h
jl short loc_81f4a6
cmp ecx, 035545844h
jg short loc_81f4a6
mov cl, byte ptr [eax + 0Ah]
and cl, 0Fh
or cl, 010h
jmp short loc_81f4ac
loc_81f4a6:
mov cl, byte ptr [eax + 0Ah]
and cl, 0Fh
loc_81f4ac:
test ebp, ebp
mov byte ptr [eax + 0Ah], cl
je short loc_81f4fe
test dword ptr ds:[unk_c9bf44], 030000h
je short loc_81f4cf
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 03Ch]
test ecx, 020000h
jne short loc_81f4d4
loc_81f4cf:
mov edx, 1
loc_81f4d4:
mov cl, byte ptr [eax + 9]
push 0
and cl, 0F1h
push eax
or cl, 1
push 1
mov byte ptr [eax + 9], cl
mov eax, dword ptr [eax + 018h]
mov ecx, dword ptr ds:[__RwD3DDevice]
push eax
push 0
push edx
mov edx, dword ptr [esi + 0Ch]
mov ebp, dword ptr [ecx]
push edx
push ecx
call dword ptr [ebp + 064h]
jmp short loc_81f533
loc_81f4fe:
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 03Ch]
test ecx, 020000h
jne short loc_81f513
mov edx, 1
loc_81f513:
mov ecx, dword ptr ds:[__RwD3DDevice]
push 0
push eax
mov eax, dword ptr [eax + 018h]
mov ebp, dword ptr [ecx]
push 1
push eax
mov eax, dword ptr [esi + 0Ch]
push 0
push edx
mov edx, dword ptr [esi + 010h]
push edx
push eax
push ecx
call dword ptr [ebp + 05Ch]
loc_81f533:
test eax, eax
jl near ptr loc_8201c2
test edi, edi
jne near ptr loc_81ffd0
loc_81f543:
mov edx, dword ptr ds:[__RwD3D9RasterExtOffset]
push esi
lea edi, [edx + esi*1]
mov dword ptr [esp + 01Ch], edi
call near ptr _Z20RwRasterGetNumLevelsP8RwRaster
add esp, 4
mov dword ptr [esp + 014h], eax
test ebx, ebx
je near ptr loc_81faed
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [esp + 01Ch], eax
jmp near ptr loc_81faf5
loc_81f572:
cmp eax, 040h
jne near ptr loc_81f721
mov eax, dword ptr [esp + 078h]
test ebp, ebp
je near ptr loc_81f636
cmp eax, 018h
jne short loc_81f594
mov edi, 014h
push edi
jmp short loc_81f5a5
loc_81f594:
mov eax, dword ptr [esp + 07Ch]
cmp eax, 0FF0000h
jne short loc_81f5bc
mov edi, 016h
push edi
loc_81f5a5:
call near ptr __rwD3D9CheckValidCubeTextureFormat
add esp, 4
test eax, eax
je near ptr loc_8201c2
mov esi, 0600h
jmp short loc_81f5e2
loc_81f5bc:
cmp eax, 0F800h
jne near ptr loc_8201c2
mov edi, 017h
push edi
call near ptr __rwD3D9CheckValidCubeTextureFormat
add esp, 4
test eax, eax
je near ptr loc_8201c2
mov esi, 0200h
loc_81f5e2:
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 02Ch]
or esi, ebx
mov dword ptr [esp + 0C4h], ecx
mov eax, esi
mov dword ptr [esp + 0B0h], edx
or al, 4
lea ecx, [esp + 0B0h]
push eax
lea edx, [esp + 0C8h]
push ecx
push edx
call near ptr __rwD3D9CheckRasterSize
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 0D0h]
add esp, 0Ch
cmp eax, ecx
jne near ptr loc_8201c2
mov edx, dword ptr [esp + 0B0h]
jmp near ptr loc_81f7f3
loc_81f636:
cmp eax, 018h
jne short loc_81f654
push 014h
call near ptr __rwD3D9CheckValidCubeTextureFormat
add esp, 4
test eax, eax
je near ptr loc_81ffd0
mov edi, 014h
jmp short loc_81f6a8
loc_81f654:
mov eax, dword ptr [esp + 07Ch]
cmp eax, 0FF0000h
jne short loc_81f678
push 016h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je near ptr loc_81ffd0
mov edi, 016h
jmp short loc_81f6a8
loc_81f678:
cmp eax, 0F800h
jne short loc_81f686
mov edi, 017h
jmp short loc_81f6a8
loc_81f686:
cmp eax, 0E0h
jne near ptr loc_8201c2
push 01Bh
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je near ptr loc_81ffd0
mov edi, 01Bh
loc_81f6a8:
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 02Ch]
mov esi, ebx
mov dword ptr [esp + 0C8h], eax
or esi, 4
lea edx, [esp + 0BCh]
push esi
lea eax, [esp + 0CCh]
push edx
push eax
mov dword ptr [esp + 0C8h], ecx
call near ptr __rwD3D9CheckRasterSize
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 0D4h]
mov ebp, dword ptr [esp + 038h]
add esp, 0Ch
cmp eax, ecx
jne near ptr loc_81ffd8
cmp ebp, dword ptr [esp + 0BCh]
jne near ptr loc_81ffd8
push esi
push edi
push ebp
push eax
call near ptr _RwD3D9RasterCreate
mov esi, eax
add esp, 010h
test esi, esi
jne near ptr loc_81f543
pop edi
pop esi
pop ebp
pop ebx
add esp, 0E0h
ret
loc_81f721:
cmp eax, 041h
jne near ptr loc_81f9bf
mov eax, dword ptr [esp + 07Ch]
test ebp, ebp
je near ptr loc_81f888
cmp eax, 0FF0000h
jne short loc_81f75a
mov edi, 016h
push edi
call near ptr __rwD3D9CheckValidCubeTextureFormat
add esp, 4
test eax, eax
je near ptr loc_8201c2
mov esi, 0600h
jmp short loc_81f7a4
loc_81f75a:
cmp eax, 07C00h
jne short loc_81f77e
mov edi, 019h
push edi
call near ptr __rwD3D9CheckValidCubeTextureFormat
add esp, 4
test eax, eax
je near ptr loc_8201c2
mov esi, 0100h
jmp short loc_81f7a4
loc_81f77e:
cmp eax, 0F00h
jne near ptr loc_8201c2
mov edi, 01Ah
push edi
call near ptr __rwD3D9CheckValidCubeTextureFormat
add esp, 4
test eax, eax
je near ptr loc_8201c2
mov esi, 0300h
loc_81f7a4:
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 02Ch]
or esi, ebx
mov dword ptr [esp + 0ACh], ecx
mov eax, esi
mov dword ptr [esp + 0A4h], edx
or al, 4
lea ecx, [esp + 0A4h]
push eax
lea edx, [esp + 0B0h]
push ecx
push edx
call near ptr __rwD3D9CheckRasterSize
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 0B8h]
add esp, 0Ch
cmp eax, ecx
jne near ptr loc_8201c2
mov edx, dword ptr [esp + 0A4h]
loc_81f7f3:
mov ecx, dword ptr [esp + 02Ch]
cmp ecx, edx
jne near ptr loc_8201c2
or esi, 084h
push esi
push 0
push ecx
push eax
call near ptr _Z14RwRasterCreateiiii
mov esi, eax
add esp, 010h
test esi, esi
je near ptr loc_8201c2
mov al, byte ptr [esi + 021h]
and al, 07Fh
mov byte ptr [esi + 021h], al
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
add eax, esi
mov cl, byte ptr [eax + 9]
and cl, 0F1h
or cl, 1
mov byte ptr [eax + 9], cl
mov ecx, dword ptr ds:[unk_c9bf44]
test ecx, 030000h
je short loc_81f855
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 03Ch]
test ecx, 020000h
jne short loc_81f85a
loc_81f855:
mov edx, 1
loc_81f85a:
mov ecx, dword ptr ds:[__RwD3DDevice]
push 0
push eax
push 1
mov ebp, dword ptr [ecx]
push edi
push 0
push edx
mov edx, dword ptr [esi + 0Ch]
push edx
push ecx
call dword ptr [ebp + 064h]
test eax, eax
jge near ptr loc_81f543
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0E0h
ret
loc_81f888:
cmp eax, 0FF0000h
jne short loc_81f8ab
push 015h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je near ptr loc_81ffd0
mov edi, 015h
jmp near ptr loc_81f944
loc_81f8ab:
cmp eax, 07C00h
jne short loc_81f8bc
mov edi, 019h
jmp near ptr loc_81f944
loc_81f8bc:
cmp eax, 0F00h
jne short loc_81f8dc
push 01Ah
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je near ptr loc_81ffd0
mov edi, 01Ah
jmp short loc_81f944
loc_81f8dc:
cmp eax, 03FFh
jne short loc_81f8fc
push 023h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je near ptr loc_81ffd0
mov edi, 023h
jmp short loc_81f944
loc_81f8fc:
cmp dword ptr [esp + 084h], 03FFh
jne short loc_81f922
push 01Fh
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je near ptr loc_81ffd0
mov edi, 01Fh
jmp short loc_81f944
loc_81f922:
cmp eax, 0E0h
jne near ptr loc_8201c2
push 01Dh
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je near ptr loc_81ffd0
mov edi, 01Dh
loc_81f944:
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 02Ch]
mov esi, ebx
mov dword ptr [esp + 0B4h], eax
or esi, 4
lea edx, [esp + 0B8h]
push esi
lea eax, [esp + 0B8h]
push edx
push eax
mov dword ptr [esp + 0C4h], ecx
call near ptr __rwD3D9CheckRasterSize
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 0C0h]
add esp, 0Ch
cmp eax, ecx
jne near ptr loc_81ffd4
mov ebp, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 0B8h]
cmp ebp, ecx
jne near ptr loc_81ffd8
push esi
push edi
push ebp
push eax
call near ptr _RwD3D9RasterCreate
mov esi, eax
add esp, 010h
test esi, esi
jne near ptr loc_81f543
pop edi
pop esi
pop ebp
pop ebx
add esp, 0E0h
ret
loc_81f9bf:
test ebp, ebp
jne near ptr loc_8201c2
mov eax, dword ptr [esp + 078h]
cmp eax, 010h
jne short loc_81fa26
mov eax, dword ptr [esp + 07Ch]
cmp eax, 0FFFFh
jne short loc_81f9f4
push 051h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je near ptr loc_8201c2
mov edi, 051h
jmp short loc_81fa72
loc_81f9f4:
cmp eax, ecx
jne near ptr loc_8201c2
cmp dword ptr [esp + 088h], 0FF00h
jne near ptr loc_8201c2
push 033h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je near ptr loc_8201c2
mov edi, 033h
jmp short loc_81fa72
loc_81fa26:
cmp eax, 8
jne near ptr loc_8201c2
cmp dword ptr [esp + 07Ch], ecx
jne short loc_81fa4e
push 032h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je near ptr loc_8201c2
mov edi, 032h
jmp short loc_81fa72
loc_81fa4e:
cmp dword ptr [esp + 088h], ecx
jne near ptr loc_8201c2
push 01Ch
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je near ptr loc_8201c2
mov edi, 01Ch
loc_81fa72:
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 02Ch]
mov esi, ebx
mov dword ptr [esp + 0C0h], ecx
or esi, 4
lea eax, [esp + 0A8h]
push esi
lea ecx, [esp + 0C4h]
push eax
push ecx
mov dword ptr [esp + 0B4h], edx
call near ptr __rwD3D9CheckRasterSize
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 0CCh]
add esp, 0Ch
cmp eax, ecx
jne near ptr loc_81ffd4
mov ebp, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 0A8h]
cmp ebp, ecx
jne near ptr loc_81ffd8
push esi
push edi
push ebp
push eax
call near ptr _RwD3D9RasterCreate
mov esi, eax
add esp, 010h
test esi, esi
jne near ptr loc_81f543
pop edi
pop esi
pop ebp
pop ebx
add esp, 0E0h
ret
loc_81faed:
mov dword ptr [esp + 01Ch], 1
loc_81faf5:
mov eax, dword ptr [esp + 090h]
loc_81fafc:
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
je near ptr loc_81fbb5
test ah, 6
je short loc_81fb25
mov dl, byte ptr [edi + 9]
and dl, 0Fh
mov byte ptr [edi + 9], dl
mov eax, dword ptr [esp + 090h]
and ah, 0F9h
jmp near ptr loc_81fbae
loc_81fb25:
test ah, 0Ah
je short loc_81fb42
mov cl, byte ptr [edi + 9]
and cl, 0Fh
or cl, 010h
mov byte ptr [edi + 9], cl
mov eax, dword ptr [esp + 090h]
and ah, 0F5h
jmp short loc_81fbae
loc_81fb42:
test ah, 012h
je short loc_81fb5f
mov dl, byte ptr [edi + 9]
and dl, 0Fh
or dl, 020h
mov byte ptr [edi + 9], dl
mov eax, dword ptr [esp + 090h]
and ah, 0EDh
jmp short loc_81fbae
loc_81fb5f:
test ah, 022h
je short loc_81fb7a
mov al, byte ptr [edi + 9]
and al, 0Fh
or al, 030h
mov byte ptr [edi + 9], al
mov eax, dword ptr [esp + 090h]
and ah, 0DDh
jmp short loc_81fbae
loc_81fb7a:
test ah, 042h
je short loc_81fb97
mov cl, byte ptr [edi + 9]
and cl, 0Fh
or cl, 040h
mov byte ptr [edi + 9], cl
mov eax, dword ptr [esp + 090h]
and ah, 0BDh
jmp short loc_81fbae
loc_81fb97:
test ah, 082h
je near ptr loc_81fd50
mov dl, byte ptr [edi + 9]
and dl, 0Fh
or dl, 050h
xor eax, eax
mov byte ptr [edi + 9], dl
loc_81fbae:
mov dword ptr [esp + 090h], eax
loc_81fbb5:
mov ecx, dword ptr [esp + 01Ch]
xor ebx, ebx
test ecx, ecx
jle near ptr loc_81fd37
loc_81fbc3:
cmp ebx, dword ptr [esp + 014h]
jl near ptr loc_81fc67
mov eax, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 010h]
mov ecx, ebx
mov edi, dword ptr ds:[__RwD3D9RasterExtOffset]
and ecx, 0FFh
sar eax, cl
sar edx, cl
test eax, eax
jne short loc_81fbee
mov eax, 1
loc_81fbee:
test edx, edx
jne short loc_81fbf7
mov edx, 1
loc_81fbf7:
test byte ptr [edi + esi*1 + 0Ah], 0F0h
jne short loc_81fc20
mov ecx, dword ptr [esi + 014h]
sar ecx, 3
imul ecx, edx
imul ecx, eax
mov eax, dword ptr [esp + 0F4h]
push ecx
push eax
call near ptr _Z12RwStreamSkipP8RwStreamj
add esp, 8
jmp near ptr loc_81fd23
loc_81fc20:
mov ebp, dword ptr [edi + esi*1 + 018h]
xor ecx, ecx
cmp ebp, 031545844h
setne cl
shr eax, 2
add ecx, 3
shr edx, 2
test eax, eax
jne short loc_81fc41
mov eax, 1
loc_81fc41:
test edx, edx
jne short loc_81fc4a
mov edx, 1
loc_81fc4a:
imul edx, eax
mov eax, dword ptr [esp + 0F4h]
shl edx, cl
mov ecx, edx
push ecx
push eax
call near ptr _Z12RwStreamSkipP8RwStreamj
add esp, 8
jmp near ptr loc_81fd23
loc_81fc67:
push 1
push ebx
push esi
call near ptr _Z12RwRasterLockP8RwRasterhi
mov ecx, dword ptr [esp + 024h]
mov ebp, eax
add esp, 0Ch
mov eax, dword ptr [ecx]
lea ecx, [esp + 0D0h]
push ecx
push ebx
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 044h]
cmp dword ptr [esp + 070h], 4
jne short loc_81fcf1
mov eax, dword ptr [esp + 074h]
cmp eax, 031545844h
je short loc_81fcd3
cmp eax, 032545844h
je short loc_81fcd3
cmp eax, 033545844h
je short loc_81fcd3
cmp eax, 034545844h
je short loc_81fcd3
cmp eax, 035545844h
je short loc_81fcd3
mov edx, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 0F4h]
mov edi, dword ptr [edx + 010h]
imul edi, dword ptr [esp + 0ECh]
push edi
push ebp
push ecx
jmp short loc_81fd0a
loc_81fcd3:
mov edi, dword ptr [esp + 0ECh]
mov eax, dword ptr [esp + 018h]
shr edi, 2
imul edi, dword ptr [eax + 010h]
mov ecx, dword ptr [esp + 0F4h]
push edi
push ebp
push ecx
jmp short loc_81fd0a
loc_81fcf1:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 0F4h]
mov edi, dword ptr [edx + 010h]
imul edi, dword ptr [esp + 0ECh]
push edi
push ebp
push eax
loc_81fd0a:
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, edi
jne near ptr loc_8201c2
push esi
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 4
loc_81fd23:
mov eax, dword ptr [esp + 01Ch]
inc ebx
cmp ebx, eax
jl near ptr loc_81fbc3
mov eax, dword ptr [esp + 090h]
loc_81fd37:
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
je short loc_81fd4c
test eax, eax
je short loc_81fd4c
mov edi, dword ptr [esp + 018h]
jmp near ptr loc_81fafc
loc_81fd4c:
mov edi, dword ptr [esp + 018h]
loc_81fd50:
mov eax, dword ptr [esp + 070h]
cmp eax, 4
jne near ptr loc_81ff9f
mov eax, dword ptr [edi + 018h]
cmp eax, 031545844h
jne near ptr loc_81ff24
push esi
call near ptr _Z20RwRasterGetNumLevelsP8RwRaster
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 0A0h], 0
jle near ptr loc_81fee0
loc_81fd8b:
mov ecx, dword ptr [esp + 0A0h]
push 2
push ecx
push esi
mov ebp, 1
call near ptr _Z12RwRasterLockP8RwRasterhi
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [esi + 0Ch]
add esp, 0Ch
cmp eax, 4
jge short loc_81fdb9
mov dword ptr [esp + 010h], ebp
mov edi, eax
xor ebp, ebp
jmp short loc_81fdcb
loc_81fdb9:
cdq
and edx, 3
mov edi, 4
add eax, edx
sar eax, 2
mov dword ptr [esp + 010h], eax
loc_81fdcb:
mov eax, dword ptr [esi + 010h]
cmp eax, 4
jge near ptr loc_81fe5e
mov ebx, eax
mov dword ptr [esp + 014h], ebx
loc_81fddd:
mov ebp, dword ptr [esp + 01Ch]
loc_81fde1:
mov ax, word ptr [ebp]
cmp ax, word ptr [ebp + 2]
ja short loc_81fe23
xor edx, edx
test ebx, ebx
jle short loc_81fe23
add ebp, 4
loc_81fdf4:
xor eax, eax
xor ecx, ecx
mov al, byte ptr [ebp]
test edi, edi
jle short loc_81fe19
loc_81fdff:
mov ebx, eax
and ebx, 3
cmp bl, 3
je near ptr loc_81fed0
shr eax, 2
inc ecx
cmp ecx, edi
jl short loc_81fdff
mov ebx, dword ptr [esp + 014h]
loc_81fe19:
inc edx
inc ebp
cmp edx, ebx
jl short loc_81fdf4
mov ebp, dword ptr [esp + 01Ch]
loc_81fe23:
mov eax, dword ptr [esp + 010h]
add ebp, 8
dec eax
mov dword ptr [esp + 01Ch], ebp
mov dword ptr [esp + 010h], eax
jne short loc_81fde1
loc_81fe35:
push esi
call near ptr _Z14RwRasterUnlockP8RwRaster
mov eax, dword ptr [esp + 0A4h]
mov ecx, dword ptr [esp + 024h]
add esp, 4
inc eax
cmp eax, ecx
mov dword ptr [esp + 0A0h], eax
jl near ptr loc_81fd8b
jmp near ptr loc_81fee0
loc_81fe5e:
cdq
and edx, 3
mov ebx, 4
add eax, edx
mov dword ptr [esp + 014h], ebx
sar eax, 2
imul eax, dword ptr [esp + 010h]
test ebp, ebp
mov dword ptr [esp + 010h], eax
je near ptr loc_81fddd
mov eax, dword ptr [esp + 01Ch]
loc_81fe85:
mov dx, word ptr [eax]
cmp dx, word ptr [eax + 2]
ja short loc_81feb5
xor edi, edi
loc_81fe90:
mov ecx, dword ptr [esp + 01Ch]
xor eax, eax
mov al, byte ptr [ecx + edi*1 + 4]
xor ecx, ecx
loc_81fe9c:
mov edx, eax
and edx, 3
cmp dl, 3
je short loc_81fed0
shr eax, 2
inc ecx
cmp ecx, 4
jl short loc_81fe9c
inc edi
cmp edi, 4
jl short loc_81fe90
loc_81feb5:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 010h]
add eax, 8
dec ecx
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 010h], ecx
jne short loc_81fe85
jmp near ptr loc_81fe35
loc_81fed0:
push esi
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 4
mov eax, 1
jmp short loc_81fee2
loc_81fee0:
xor eax, eax
loc_81fee2:
mov ecx, dword ptr [esp + 018h]
test al, al
mov byte ptr [ecx + 8], al
jne short loc_81ff06
mov dl, byte ptr [esi + 023h]
mov eax, esi
and dl, 0F2h
pop edi
or dl, 2
mov byte ptr [esi + 023h], dl
pop esi
pop ebp
pop ebx
add esp, 0E0h
ret
loc_81ff06:
mov al, byte ptr [esi + 023h]
mov dword ptr [esi + 014h], 010h
and al, 0F1h
pop edi
or al, 1
mov byte ptr [esi + 023h], al
mov eax, esi
pop esi
pop ebp
pop ebx
add esp, 0E0h
ret
loc_81ff24:
cmp eax, 032545844h
je short loc_81ff7d
cmp eax, 033545844h
je short loc_81ff7d
cmp eax, 034545844h
je short loc_81ff7d
cmp eax, 035545844h
je short loc_81ff7d
mov cl, byte ptr [eax*4 + __rwD3D9PixelFormatInfo]
xor edx, edx
mov byte ptr [edi + 8], cl
mov dl, byte ptr [eax*4 + unk_b4e7e1]
mov dword ptr [esi + 014h], edx
mov dl, byte ptr [esi + 023h]
and dl, 0F0h
mov byte ptr [esi + 023h], dl
mov ecx, dword ptr [edi + 018h]
mov al, dl
pop edi
mov dl, byte ptr [ecx*4 + unk_b4e7e3]
or dl, al
mov eax, esi
mov byte ptr [esi + 023h], dl
pop esi
pop ebp
pop ebx
add esp, 0E0h
ret
loc_81ff7d:
mov byte ptr [edi + 8], 1
mov al, byte ptr [esi + 023h]
and al, 0F3h
mov dword ptr [esi + 014h], 010h
or al, 3
pop edi
mov byte ptr [esi + 023h], al
mov eax, esi
pop esi
pop ebp
pop ebx
add esp, 0E0h
ret
loc_81ff9f:
test al, 1
jne short loc_81ffbf
mov eax, dword ptr [esp + 088h]
test eax, eax
jne short loc_81ffbf
mov byte ptr [edi + 8], 0
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 0E0h
ret
loc_81ffbf:
mov byte ptr [edi + 8], 1
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 0E0h
ret
loc_81ffd0:
mov eax, dword ptr [esp + 030h]
loc_81ffd4:
mov ebp, dword ptr [esp + 02Ch]
loc_81ffd8:
mov ecx, dword ptr [esp + 070h]
mov dword ptr [esp + 010h], 0
cmp ecx, 4
jne near ptr loc_820081
mov esi, dword ptr [esp + 034h]
test esi, esi
jne near ptr loc_82016b
mov ecx, dword ptr [esp + 074h]
cmp ecx, 031545844h
jb short loc_820067
cmp ecx, 035545844h
ja short loc_820067
cmp ecx, 031545844h
jne short loc_82001c
mov ecx, 3
jmp short loc_820047
loc_82001c:
cmp ecx, 032545844h
je short loc_82003c
cmp ecx, 033545844h
je short loc_82003c
cmp ecx, 034545844h
je short loc_82003c
cmp ecx, 035545844h
jne short loc_820043
loc_82003c:
mov ecx, 4
jmp short loc_820047
loc_820043:
mov ecx, dword ptr [esp + 020h]
loc_820047:
shr eax, 2
jne short loc_820051
mov eax, 1
loc_820051:
shr ebp, 2
mov esi, ebp
jne short loc_82005d
mov esi, 1
loc_82005d:
imul esi, eax
shl esi, cl
jmp near ptr loc_82016b
loc_820067:
xor edx, edx
mov dl, byte ptr [ecx*4 + unk_b4e7e1]
mov esi, edx
shr esi, 3
imul esi, eax
mov dword ptr [esp + 018h], esi
jmp near ptr loc_820168
loc_820081:
test dword ptr [esp + 028h], 080000h
je short loc_820108
mov ecx, dword ptr [esp + 078h]
mov esi, dword ptr [esp + 034h]
cmp ecx, 8
jne short loc_8200a1
mov dword ptr [esp + 018h], eax
jmp near ptr loc_82016b
loc_8200a1:
cmp ecx, 010h
jne short loc_8200b1
add eax, eax
mov dword ptr [esp + 018h], eax
jmp near ptr loc_82016b
loc_8200b1:
cmp ecx, 018h
jne short loc_8200c2
lea ecx, [eax + eax*2]
mov dword ptr [esp + 018h], ecx
jmp near ptr loc_82016b
loc_8200c2:
cmp ecx, 020h
jne short loc_8200d7
lea edx, [eax*4]
mov dword ptr [esp + 018h], edx
jmp near ptr loc_82016b
loc_8200d7:
cmp ecx, 040h
jne short loc_8200e8
shl eax, 3
mov dword ptr [esp + 018h], eax
jmp near ptr loc_82016b
loc_8200e8:
cmp dword ptr [esp + 07Ch], 0FF0000h
jne short loc_8200ff
lea ecx, [eax*4]
mov dword ptr [esp + 018h], ecx
jmp short loc_82016b
loc_8200ff:
lea edx, [eax + eax*1]
mov dword ptr [esp + 018h], edx
jmp short loc_82016b
loc_820108:
mov ecx, dword ptr [esp + 034h]
test ecx, ecx
jne short loc_820162
mov ecx, dword ptr [esp + 078h]
cmp ecx, 8
jne short loc_82011d
mov ecx, eax
jmp short loc_82015e
loc_82011d:
cmp ecx, 010h
je short loc_82015b
cmp ecx, 018h
jne short loc_82012c
lea ecx, [eax + eax*2]
jmp short loc_82015e
loc_82012c:
cmp ecx, 020h
jne short loc_82013a
lea ecx, [eax*4]
jmp short loc_82015e
loc_82013a:
cmp ecx, 040h
jne short loc_820148
lea ecx, [eax*8]
jmp short loc_82015e
loc_820148:
mov ecx, dword ptr [esp + 07Ch]
cmp ecx, 0FF0000h
lea ecx, [eax*4]
je short loc_82015e
loc_82015b:
lea ecx, [eax + eax*1]
loc_82015e:
mov dword ptr [esp + 034h], ecx
loc_820162:
mov esi, ecx
mov dword ptr [esp + 018h], ecx
loc_820168:
imul esi, ebp
loc_82016b:
mov eax, dword ptr ds:[_RwEngineInstance]
push 010018h
push esi
call dword ptr [eax + 0134h]
mov ecx, dword ptr [esp + 0FCh]
mov edi, eax
push esi
push edi
push ecx
mov dword ptr [esp + 030h], edi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 014h
cmp eax, esi
jne short loc_8201b2
mov eax, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 030h]
push 020h
push eax
push ecx
call near ptr _Z13RwImageCreateiii
mov ebp, eax
add esp, 0Ch
test ebp, ebp
jne short loc_8201cf
loc_8201b2:
mov edx, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [edx + 0138h]
add esp, 4
loc_8201c2:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0E0h
ret
loc_8201cf:
push ebp
call near ptr _Z21RwImageAllocatePixelsP7RwImage
mov eax, dword ptr [esp + 074h]
add esp, 4
cmp eax, 4
jne near ptr loc_820352
mov eax, dword ptr [esp + 074h]
cmp eax, 033545844h
ja near ptr loc_820307
je short loc_82020d
cmp eax, 024h
je short loc_82026d
cmp eax, 031545844h
je short loc_820242
cmp eax, 032545844h
jne near ptr loc_820968
loc_82020d:
push 01Ah
call near ptr __rwD3D9CheckValidTextureFormat
neg eax
sbb eax, eax
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 034h]
and eax, 0200h
add eax, 0100h
push edi
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [ebp + 014h]
push eax
push ecx
push edx
call near ptr sub_81ea70
add esp, 014h
jmp near ptr loc_820968
loc_820242:
mov eax, dword ptr [ebp + 014h]
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 030h]
push edi
push eax
push ecx
push edx
call near ptr sub_81e720
add esp, 010h
neg eax
sbb eax, eax
xor al, al
add eax, 0200h
mov dword ptr [esp + 010h], eax
jmp near ptr loc_820968
loc_82026d:
push 015h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je short loc_820285
mov dword ptr [esp + 010h], 0500h
jmp short loc_8202a1
loc_820285:
push 01Ah
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
neg eax
sbb eax, eax
and eax, 0200h
add eax, 0100h
mov dword ptr [esp + 010h], eax
loc_8202a1:
mov eax, dword ptr [esp + 02Ch]
xor edi, edi
test eax, eax
jbe near ptr loc_820968
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 030h]
lea ebx, [eax + 3]
loc_8202ba:
mov eax, dword ptr [ebp + 010h]
mov esi, dword ptr [ebp + 014h]
imul eax, edi
add eax, esi
xor esi, esi
test edx, edx
jbe short loc_8202f3
mov ecx, ebx
loc_8202cd:
mov dl, byte ptr [ecx - 2]
add ecx, 8
mov byte ptr [eax], dl
mov dl, byte ptr [ecx - 8]
mov byte ptr [eax + 1], dl
mov dl, byte ptr [ecx - 6]
mov byte ptr [eax + 2], dl
mov dl, byte ptr [ecx - 4]
mov byte ptr [eax + 3], dl
mov edx, dword ptr [esp + 030h]
add eax, 4
inc esi
cmp esi, edx
jb short loc_8202cd
loc_8202f3:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 02Ch]
inc edi
add ebx, ecx
cmp edi, eax
jb short loc_8202ba
jmp near ptr loc_820968
loc_820307:
cmp eax, 034545844h
je short loc_82031d
cmp eax, 035545844h
jne near ptr loc_820968
mov edi, dword ptr [esp + 01Ch]
loc_82031d:
push 01Ah
call near ptr __rwD3D9CheckValidTextureFormat
neg eax
sbb eax, eax
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 034h]
and eax, 0200h
add eax, 0100h
push edi
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [ebp + 014h]
push eax
push ecx
push edx
call near ptr sub_81edc0
add esp, 014h
jmp near ptr loc_820968
loc_820352:
cmp eax, 040h
jne near ptr loc_820578
cmp dword ptr [esp + 078h], 018h
jne short loc_8203df
push 016h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
neg eax
sbb eax, eax
xor edi, edi
and eax, 0400h
add eax, 0200h
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 02Ch]
test eax, eax
jbe near ptr loc_820968
mov ebx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 030h]
loc_820394:
mov eax, dword ptr [ebp + 010h]
mov esi, dword ptr [ebp + 014h]
imul eax, edi
add eax, esi
xor esi, esi
test edx, edx
mov ecx, ebx
jbe short loc_8203cb
loc_8203a7:
mov dl, byte ptr [ecx + 2]
add ecx, 3
mov byte ptr [eax], dl
mov dl, byte ptr [ecx - 2]
mov byte ptr [eax + 1], dl
mov dl, byte ptr [ecx - 3]
mov byte ptr [eax + 2], dl
mov byte ptr [eax + 3], 0FFh
mov edx, dword ptr [esp + 030h]
add eax, 4
inc esi
cmp esi, edx
jb short loc_8203a7
loc_8203cb:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 02Ch]
inc edi
add ebx, ecx
cmp edi, eax
jb short loc_820394
jmp near ptr loc_820968
loc_8203df:
mov eax, dword ptr [esp + 07Ch]
cmp eax, 0FF0000h
jne near ptr loc_820478
push 016h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
neg eax
sbb eax, eax
xor edx, edx
and eax, 0400h
add eax, 0200h
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 02Ch]
test eax, eax
jbe near ptr loc_820968
mov esi, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esp + 014h], esi
loc_820424:
mov eax, dword ptr [ebp + 010h]
mov edi, dword ptr [ebp + 014h]
imul eax, edx
add eax, edi
xor edi, edi
test ecx, ecx
jbe short loc_82045c
loc_820435:
mov ecx, dword ptr [esi]
mov byte ptr [eax + 3], 0FFh
mov ebx, ecx
mov byte ptr [eax + 2], cl
shr ebx, 010h
mov byte ptr [eax], bl
mov ebx, ecx
shr ebx, 8
mov byte ptr [eax + 1], bl
mov ecx, dword ptr [esp + 030h]
add esi, 4
add eax, 4
inc edi
cmp edi, ecx
jb short loc_820435
loc_82045c:
mov esi, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 02Ch]
inc edx
add esi, edi
cmp edx, eax
mov dword ptr [esp + 014h], esi
jb short loc_820424
jmp near ptr loc_820968
loc_820478:
cmp eax, 0F800h
jne short loc_8204fe
mov eax, dword ptr [esp + 02Ch]
xor edx, edx
test eax, eax
mov dword ptr [esp + 010h], 0200h
jbe near ptr loc_820968
mov esi, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esp + 014h], esi
loc_8204a1:
mov eax, dword ptr [ebp + 010h]
mov edi, dword ptr [ebp + 014h]
imul eax, edx
add eax, edi
xor edi, edi
test ecx, ecx
jbe short loc_8204e2
loc_8204b2:
mov cx, word ptr [esi]
xor ebx, ebx
mov bl, ch
mov byte ptr [eax + 3], 0FFh
and bl, 0F8h
add esi, 2
mov byte ptr [eax], bl
mov ebx, ecx
shr ebx, 3
and bl, 0FCh
shl cl, 3
mov byte ptr [eax + 1], bl
mov byte ptr [eax + 2], cl
mov ecx, dword ptr [esp + 030h]
add eax, 4
inc edi
cmp edi, ecx
jb short loc_8204b2
loc_8204e2:
mov esi, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 02Ch]
inc edx
add esi, edi
cmp edx, eax
mov dword ptr [esp + 014h], esi
jb short loc_8204a1
jmp near ptr loc_820968
loc_8204fe:
cmp eax, 0E0h
jne near ptr loc_820968
mov eax, dword ptr [esp + 02Ch]
xor edx, edx
test eax, eax
mov dword ptr [esp + 010h], 0200h
jbe near ptr loc_820968
mov edi, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 030h]
loc_820527:
mov eax, dword ptr [ebp + 010h]
mov esi, dword ptr [ebp + 014h]
imul eax, edx
add eax, esi
xor esi, esi
test ecx, ecx
jbe short loc_820564
loc_820538:
mov cl, byte ptr [edi + esi*1]
mov byte ptr [eax + 3], 0FFh
mov bl, cl
add eax, 4
and bl, 0E0h
mov byte ptr [eax - 4], bl
mov bl, cl
and bl, 0FCh
shl bl, 3
shl cl, 6
mov byte ptr [eax - 3], bl
mov byte ptr [eax - 2], cl
mov ecx, dword ptr [esp + 030h]
inc esi
cmp esi, ecx
jb short loc_820538
loc_820564:
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 02Ch]
inc edx
add edi, esi
cmp edx, eax
jb short loc_820527
jmp near ptr loc_820968
loc_820578:
cmp eax, 041h
jne near ptr loc_820968
mov eax, dword ptr [esp + 07Ch]
cmp eax, 0FF0000h
jne near ptr loc_820634
push 015h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je short loc_8205a8
mov dword ptr [esp + 010h], 0500h
jmp short loc_8205c4
loc_8205a8:
push 01Ah
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
neg eax
sbb eax, eax
and eax, 0200h
add eax, 0100h
mov dword ptr [esp + 010h], eax
loc_8205c4:
mov eax, dword ptr [esp + 02Ch]
xor edx, edx
test eax, eax
jbe near ptr loc_820968
mov esi, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esp + 014h], esi
loc_8205de:
mov eax, dword ptr [ebp + 010h]
mov edi, dword ptr [ebp + 014h]
imul eax, edx
add eax, edi
xor edi, edi
test ecx, ecx
jbe short loc_820618
loc_8205ef:
mov ecx, dword ptr [esi]
add esi, 4
mov ebx, ecx
mov byte ptr [eax + 2], cl
shr ebx, 010h
mov byte ptr [eax], bl
mov ebx, ecx
shr ebx, 8
shr ecx, 018h
mov byte ptr [eax + 1], bl
mov byte ptr [eax + 3], cl
mov ecx, dword ptr [esp + 030h]
add eax, 4
inc edi
cmp edi, ecx
jb short loc_8205ef
loc_820618:
mov esi, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 02Ch]
inc edx
add esi, edi
cmp edx, eax
mov dword ptr [esp + 014h], esi
jb short loc_8205de
jmp near ptr loc_820968
loc_820634:
cmp eax, 07C00h
jne near ptr loc_8206c9
mov eax, dword ptr [esp + 02Ch]
xor edx, edx
test eax, eax
mov dword ptr [esp + 010h], 0100h
jbe near ptr loc_820968
mov edi, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esp + 014h], edi
loc_820661:
mov eax, dword ptr [ebp + 010h]
mov esi, dword ptr [ebp + 014h]
imul eax, edx
add eax, esi
xor esi, esi
test ecx, ecx
jbe short loc_8206ad
loc_820672:
mov cx, word ptr [edi]
test ch, ch
jns short loc_82067f
mov byte ptr [eax + 3], 0FFh
jmp short loc_820683
loc_82067f:
mov byte ptr [eax + 3], 0
loc_820683:
mov ebx, ecx
add edi, 2
shr ebx, 7
and bl, 0F8h
mov byte ptr [eax], bl
mov ebx, ecx
shr ebx, 2
and bl, 0F8h
shl cl, 3
mov byte ptr [eax + 1], bl
mov byte ptr [eax + 2], cl
mov ecx, dword ptr [esp + 030h]
add eax, 4
inc esi
cmp esi, ecx
jb short loc_820672
loc_8206ad:
mov edi, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 02Ch]
inc edx
add edi, esi
cmp edx, eax
mov dword ptr [esp + 014h], edi
jb short loc_820661
jmp near ptr loc_820968
loc_8206c9:
cmp eax, 0F00h
jne near ptr loc_82076b
push 01Ah
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
neg eax
sbb eax, eax
xor edx, edx
and eax, 0200h
add eax, 0100h
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 02Ch]
test eax, eax
jbe near ptr loc_820968
mov esi, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esp + 014h], esi
loc_82070a:
mov eax, dword ptr [ebp + 010h]
mov edi, dword ptr [ebp + 014h]
imul eax, edx
add eax, edi
xor edi, edi
test ecx, ecx
jbe short loc_82074f
loc_82071b:
mov cx, word ptr [esi]
xor ebx, ebx
mov bl, ch
add esi, 2
and bl, 0F0h
mov byte ptr [eax + 3], bl
mov ebx, ecx
shr ebx, 4
and bl, 0F0h
mov byte ptr [eax], bl
mov bl, cl
and bl, 0F0h
shl cl, 4
mov byte ptr [eax + 1], bl
mov byte ptr [eax + 2], cl
mov ecx, dword ptr [esp + 030h]
add eax, 4
inc edi
cmp edi, ecx
jb short loc_82071b
loc_82074f:
mov esi, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 02Ch]
inc edx
add esi, edi
cmp edx, eax
mov dword ptr [esp + 014h], esi
jb short loc_82070a
jmp near ptr loc_820968
loc_82076b:
cmp eax, 03FFh
jne near ptr loc_820824
push 015h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je short loc_82078e
mov dword ptr [esp + 010h], 0500h
jmp short loc_8207aa
loc_82078e:
push 01Ah
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
neg eax
sbb eax, eax
and eax, 0200h
add eax, 0100h
mov dword ptr [esp + 010h], eax
loc_8207aa:
mov eax, dword ptr [esp + 02Ch]
xor edx, edx
test eax, eax
jbe near ptr loc_820968
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 030h]
mov dword ptr [esp + 014h], esi
loc_8207c4:
mov ecx, dword ptr [ebp + 010h]
mov edi, dword ptr [ebp + 014h]
imul ecx, edx
add ecx, edi
xor edi, edi
test eax, eax
jbe short loc_820808
loc_8207d5:
mov eax, dword ptr [esi]
add esi, 4
mov ebx, eax
add ecx, 4
shr ebx, 016h
mov byte ptr [ecx - 4], bl
mov ebx, eax
shr ebx, 0Ch
mov byte ptr [ecx - 3], bl
mov ebx, eax
shr ebx, 2
mov byte ptr [ecx - 2], bl
mov bl, 055h
shr eax, 01Eh
imul bl
mov byte ptr [ecx - 1], al
mov eax, dword ptr [esp + 030h]
inc edi
cmp edi, eax
jb short loc_8207d5
loc_820808:
mov esi, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 02Ch]
inc edx
add esi, edi
cmp edx, ecx
mov dword ptr [esp + 014h], esi
jb short loc_8207c4
jmp near ptr loc_820968
loc_820824:
cmp eax, 0E0h
jne near ptr loc_8208b2
mov eax, dword ptr [esp + 02Ch]
xor edx, edx
test eax, eax
mov dword ptr [esp + 010h], 0300h
jbe near ptr loc_820968
mov esi, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esp + 014h], esi
loc_820851:
mov eax, dword ptr [ebp + 010h]
mov edi, dword ptr [ebp + 014h]
imul eax, edx
add eax, edi
xor edi, edi
test ecx, ecx
jbe short loc_820896
loc_820862:
mov cx, word ptr [esi]
add esi, 2
mov bl, cl
add eax, 4
and bl, 0E0h
mov byte ptr [eax - 4], bl
mov bl, cl
and bl, 0FCh
shl bl, 3
mov byte ptr [eax - 3], bl
mov bl, cl
shl bl, 6
mov byte ptr [eax - 2], bl
xor ebx, ebx
mov bl, ch
inc edi
mov byte ptr [eax - 1], bl
mov ecx, dword ptr [esp + 030h]
cmp edi, ecx
jb short loc_820862
loc_820896:
mov esi, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 02Ch]
inc edx
add esi, edi
cmp edx, eax
mov dword ptr [esp + 014h], esi
jb short loc_820851
jmp near ptr loc_820968
loc_8208b2:
cmp dword ptr [esp + 084h], 03FFh
jne near ptr loc_820968
push 015h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je short loc_8208db
mov dword ptr [esp + 010h], 0500h
jmp short loc_8208f7
loc_8208db:
push 01Ah
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
neg eax
sbb eax, eax
and eax, 0200h
add eax, 0100h
mov dword ptr [esp + 010h], eax
loc_8208f7:
mov eax, dword ptr [esp + 02Ch]
xor edx, edx
test eax, eax
jbe short loc_820968
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 030h]
mov dword ptr [esp + 014h], esi
loc_82090d:
mov ecx, dword ptr [ebp + 010h]
mov edi, dword ptr [ebp + 014h]
imul ecx, edx
add ecx, edi
xor edi, edi
test eax, eax
jbe short loc_820951
loc_82091e:
mov eax, dword ptr [esi]
add esi, 4
mov ebx, eax
add ecx, 4
shr ebx, 2
mov byte ptr [ecx - 4], bl
mov ebx, eax
shr ebx, 0Ch
mov byte ptr [ecx - 3], bl
mov ebx, eax
shr ebx, 016h
mov byte ptr [ecx - 2], bl
mov bl, 055h
shr eax, 01Eh
imul bl
mov byte ptr [ecx - 1], al
mov eax, dword ptr [esp + 030h]
inc edi
cmp edi, eax
jb short loc_82091e
loc_820951:
mov esi, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 02Ch]
inc edx
add esi, edi
cmp edx, ecx
mov dword ptr [esp + 014h], esi
jb short loc_82090d
loc_820968:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
mov ecx, dword ptr [esp + 024h]
add esp, 4
test ecx, ecx
je short loc_820987
or ch, 010h
loc_820987:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 02Ch]
or eax, ecx
or al, 4
push eax
mov eax, dword ptr [esp + 034h]
push 0
push edx
push eax
call near ptr _Z14RwRasterCreateiiii
mov esi, eax
add esp, 010h
test esi, esi
jne short loc_8209c0
push ebp
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0E0h
ret
loc_8209c0:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [ebp + 4]
cmp ecx, eax
jne short loc_8209d4
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [esi + 010h]
cmp ecx, edx
je short loc_8209ec
loc_8209d4:
mov edx, dword ptr [esi + 010h]
push edx
push eax
push ebp
call near ptr _RwImageCreateResample
push ebp
mov edi, eax
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 010h
mov ebp, edi
loc_8209ec:
push ebp
push esi
call near ptr _Z20RwRasterSetFromImageP8RwRasterP7RwImage
push ebp
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 0Ch
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 0E0h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
