.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9RasterCreate:near
extern _RwTextureSetMaskName:near
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z14RwRasterCreateiiii:near
extern _Z14RwRasterUnlockP8RwRaster:near
extern _Z15RwRasterDestroyP8RwRaster:near
extern _Z15RwTextureCreateP8RwRaster:near
extern _Z16RwTextureSetNameP9RwTexturePKc:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z19RwRasterLockPaletteP8RwRasteri:near
extern _Z21RwRasterUnlockPaletteP8RwRaster:near
extern __RwD3D9RasterExtOffset:byte
extern __RwD3DDevice:byte
extern __rwD3D9CheckAutoMipmapGenCubeTextureFormat:near
extern __rwD3D9CheckAutoMipmapGenTextureFormat:near
extern __rwD3D9CheckValidTextureFormat:near
extern _gtaD3D9CreateTexture:near
extern unk_c9bf44:byte
public __rwD3D9NativeTextureRead
public loc_4cd912
public loc_4cd932
public loc_4cd967
public loc_4cd9af
public loc_4cd9ca
public loc_4cd9f3
public loc_4cda1e
public loc_4cda74
public loc_4cda89
public loc_4cdac2
public loc_4cdb04
public loc_4cdb4d
public loc_4cdb81
public loc_4cdb92
public loc_4cdc08
public loc_4cdc44
public loc_4cdc4c
public loc_4cdc86
public loc_4cdc8f
public loc_4cdc92
public loc_4cdca0
public loc_4cdd03
public loc_4cdd18
public loc_4cdda8
public loc_4cdda9
public loc_4cddc1
public loc_4cddca
.text segment byte public use32 'CODE'
__rwD3D9NativeTextureRead:
sub esp, 070h
push ebx
push ebp
mov ebp, dword ptr [esp + 07Ch]
push esi
push edi
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 028h]
push ecx
push 1
push ebp
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_4cddca
mov eax, dword ptr [esp + 01Ch]
cmp eax, 034000h
jb near ptr loc_4cddca
cmp eax, 036003h
ja near ptr loc_4cddca
push 048h
lea edx, [esp + 03Ch]
push edx
push ebp
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 048h
jne near ptr loc_4cddca
cmp dword ptr [esp + 038h], 9
jne near ptr loc_4cddca
push 010h
lea eax, [esp + 02Ch]
push eax
push ebp
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 010h
jne near ptr loc_4cddca
mov cx, word ptr [esp + 036h]
test ch, 8
je near ptr loc_4cda1e
mov ebp, dword ptr [esp + 02Ch]
push ebp
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je near ptr loc_4cddca
movzx ecx, byte ptr [esp + 036h]
mov eax, dword ptr [esp + 028h]
movzx edx, byte ptr [esp + 034h]
or ecx, 080h
or ecx, eax
movzx eax, word ptr [esp + 032h]
push ecx
movzx ecx, word ptr [esp + 034h]
push edx
push eax
push ecx
call near ptr _Z14RwRasterCreateiiii
mov esi, eax
add esp, 010h
test esi, esi
je near ptr loc_4cddca
mov al, byte ptr [esi + 023h]
test al, al
mov edx, dword ptr ds:[__RwD3D9RasterExtOffset]
movzx ebx, byte ptr [esp + 035h]
lea edi, [edx + esi*1]
js short loc_4cd912
mov ebx, 1
loc_4cd912:
test byte ptr [esp + 037h], 2
je near ptr loc_4cd9ca
test dword ptr ds:[unk_c9bf44], 030000h
jne short loc_4cd932
cmp ebx, 1
ja near ptr loc_4cddc1
loc_4cd932:
mov al, byte ptr [edi + 9]
and al, 0F1h
or al, 1
mov byte ptr [edi + 9], al
mov ecx, dword ptr [esp + 028h]
and ecx, 09000h
cmp ecx, 09000h
jne short loc_4cd967
push ebp
call near ptr __rwD3D9CheckAutoMipmapGenCubeTextureFormat
add esp, 4
test eax, eax
je short loc_4cd967
mov dl, byte ptr [edi + 0Ah]
and dl, 0F1h
or dl, 1
mov byte ptr [edi + 0Ah], dl
loc_4cd967:
mov dl, byte ptr [edi + 0Ah]
mov eax, dword ptr ds:[__RwD3DDevice]
mov ecx, dword ptr [eax]
and dl, 0Fh
push 0
neg dl
push edi
push 1
push ebp
sbb edx, edx
and edx, 0400h
push edx
mov edx, dword ptr [esi + 0Ch]
push ebx
push edx
push eax
call dword ptr [ecx + 064h]
test eax, eax
jl near ptr loc_4cddc1
and byte ptr [esi + 021h], 07Fh
mov al, byte ptr [esp + 037h]
mov cl, byte ptr [edi + 9]
and al, 1
and cl, 0F1h
or cl, 1
mov byte ptr [edi + 8], al
mov byte ptr [edi + 9], cl
loc_4cd9af:
mov dl, byte ptr [edi + 0Ah]
and dl, 0Fh
or dl, 010h
mov dword ptr [edi + 018h], ebp
mov ebp, dword ptr [esp + 084h]
mov byte ptr [edi + 0Ah], dl
jmp near ptr loc_4cdb81
loc_4cd9ca:
mov eax, dword ptr [esp + 028h]
and eax, 09000h
cmp eax, 09000h
jne short loc_4cd9f3
push ebp
call near ptr __rwD3D9CheckAutoMipmapGenTextureFormat
add esp, 4
test eax, eax
je short loc_4cd9f3
mov cl, byte ptr [edi + 0Ah]
and cl, 0F1h
or cl, 1
mov byte ptr [edi + 0Ah], cl
loc_4cd9f3:
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [esi + 0Ch]
push edi
push ebp
push ebx
push edx
push eax
call near ptr _gtaD3D9CreateTexture
add esp, 014h
test eax, eax
jl near ptr loc_4cddc1
and byte ptr [esi + 021h], 07Fh
mov cl, byte ptr [esp + 037h]
and cl, 1
mov byte ptr [edi + 8], cl
jmp short loc_4cd9af
loc_4cda1e:
test ch, 2
je near ptr loc_4cdb04
movzx edx, word ptr [esp + 032h]
movzx eax, cl
mov ecx, dword ptr [esp + 028h]
or eax, 080h
or eax, ecx
movzx ecx, byte ptr [esp + 034h]
push eax
movzx eax, word ptr [esp + 034h]
push ecx
push edx
push eax
call near ptr _Z14RwRasterCreateiiii
mov esi, eax
add esp, 010h
test esi, esi
je near ptr loc_4cddca
mov al, byte ptr [esi + 023h]
test al, al
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
movzx ebx, byte ptr [esp + 035h]
lea edi, [ecx + esi*1]
js short loc_4cda74
mov ebx, 1
loc_4cda74:
test dword ptr ds:[unk_c9bf44], 030000h
jne short loc_4cda89
cmp ebx, 1
ja near ptr loc_4cddc1
loc_4cda89:
mov dl, byte ptr [edi + 9]
and dl, 0F1h
or dl, 1
mov byte ptr [edi + 9], dl
mov eax, dword ptr [esp + 028h]
and eax, 09000h
cmp eax, 09000h
jne short loc_4cdac2
mov ecx, dword ptr [esp + 02Ch]
push ecx
call near ptr __rwD3D9CheckAutoMipmapGenCubeTextureFormat
add esp, 4
test eax, eax
je short loc_4cdac2
mov dl, byte ptr [edi + 0Ah]
and dl, 0F1h
or dl, 1
mov byte ptr [edi + 0Ah], dl
loc_4cdac2:
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr ds:[__RwD3DDevice]
push 0
push edi
mov ecx, dword ptr [eax]
push 1
push edx
mov dl, byte ptr [edi + 0Ah]
and dl, 0Fh
neg dl
sbb edx, edx
and edx, 0400h
push edx
mov edx, dword ptr [esi + 0Ch]
push ebx
push edx
push eax
call dword ptr [ecx + 064h]
test eax, eax
jl near ptr loc_4cddc1
and byte ptr [esi + 021h], 07Fh
mov al, byte ptr [esp + 037h]
and al, 1
mov byte ptr [edi + 8], al
jmp short loc_4cdb81
loc_4cdb04:
mov eax, dword ptr [esp + 028h]
test eax, 0FFFF6FFFh
movzx ecx, cl
je short loc_4cdb4d
movzx edx, byte ptr [esp + 034h]
or ecx, eax
movzx eax, word ptr [esp + 032h]
push ecx
movzx ecx, word ptr [esp + 034h]
push edx
push eax
push ecx
call near ptr _Z14RwRasterCreateiiii
mov esi, eax
add esp, 010h
test esi, esi
je near ptr loc_4cddca
mov edx, dword ptr ds:[__RwD3D9RasterExtOffset]
mov al, byte ptr [edx + esi*1 + 0Ah]
lea edi, [edx + esi*1]
and al, 0Fh
mov byte ptr [edi + 0Ah], al
jmp short loc_4cdb81
loc_4cdb4d:
mov edx, dword ptr [esp + 02Ch]
and eax, 09000h
or eax, ecx
movzx ecx, word ptr [esp + 030h]
push eax
movzx eax, word ptr [esp + 036h]
push edx
push eax
push ecx
call near ptr _RwD3D9RasterCreate
mov esi, eax
add esp, 010h
test esi, esi
je near ptr loc_4cddca
mov edx, dword ptr ds:[__RwD3D9RasterExtOffset]
lea edi, [edx + esi*1]
loc_4cdb81:
test byte ptr [esp + 037h], 4
je short loc_4cdb92
test byte ptr [edi + 0Ah], 0Fh
je near ptr loc_4cddc1
loc_4cdb92:
mov eax, dword ptr [esp + 028h]
xor ecx, ecx
mov ch, byte ptr [esi + 023h]
cmp eax, ecx
jne near ptr loc_4cddc1
mov edx, dword ptr [esp + 02Ch]
cmp edx, dword ptr [edi + 018h]
jne near ptr loc_4cddc1
movzx ecx, word ptr [esp + 030h]
cmp ecx, dword ptr [esi + 0Ch]
jne near ptr loc_4cddc1
movzx edx, word ptr [esp + 032h]
cmp edx, dword ptr [esi + 010h]
jne near ptr loc_4cddc1
test ah, 040h
je short loc_4cdc08
push 1
push esi
call near ptr _Z19RwRasterLockPaletteP8RwRasteri
push 080h
push eax
push ebp
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 014h
cmp eax, 080h
push esi
je short loc_4cdc44
call near ptr _Z21RwRasterUnlockPaletteP8RwRaster
push esi
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 8
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 070h
ret
loc_4cdc08:
test ah, 020h
je short loc_4cdc4c
push 1
push esi
call near ptr _Z19RwRasterLockPaletteP8RwRasteri
push 0400h
push eax
push ebp
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 014h
cmp eax, 0400h
push esi
je short loc_4cdc44
call near ptr _Z21RwRasterUnlockPaletteP8RwRaster
push esi
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 8
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 070h
ret
loc_4cdc44:
call near ptr _Z21RwRasterUnlockPaletteP8RwRaster
add esp, 4
loc_4cdc4c:
mov al, byte ptr [esi + 023h]
xor edx, edx
mov dl, al
and edx, 010h
mov cl, dl
not cl
and cl, al
mov byte ptr [esi + 023h], cl
mov al, byte ptr [edi + 9]
and al, 0Fh
mov cl, al
neg cl
mov dword ptr [esp + 020h], edx
sbb ecx, ecx
and ecx, 5
inc ecx
mov dword ptr [esp + 018h], ecx
test byte ptr [edi + 0Ah], 0Fh
je short loc_4cdc86
mov dword ptr [esp + 010h], 1
jmp short loc_4cdc8f
loc_4cdc86:
movzx ecx, byte ptr [esp + 035h]
mov dword ptr [esp + 010h], ecx
loc_4cdc8f:
mov byte ptr [edi + 9], al
loc_4cdc92:
mov eax, dword ptr [esp + 010h]
xor ebp, ebp
test eax, eax
jbe short loc_4cdd03
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4cdca0:
push 1
push ebp
push esi
call near ptr _Z12RwRasterLockP8RwRasterhi
push 4
lea edx, [esp + 024h]
mov ebx, eax
mov eax, dword ptr [esp + 094h]
push edx
push eax
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 018h
cmp eax, 4
jne near ptr loc_4cdda8
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 084h]
push ecx
push ebx
push edx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 020h]
add esp, 0Ch
cmp eax, ecx
push esi
jne near ptr loc_4cdda9
call near ptr _Z14RwRasterUnlockP8RwRaster
mov eax, dword ptr [esp + 014h]
add esp, 4
inc ebp
cmp ebp, eax
jb short loc_4cdca0
mov edx, dword ptr [esp + 020h]
loc_4cdd03:
mov al, byte ptr [edi + 9]
mov cl, al
and cl, 0Fh
je short loc_4cdd18
and al, 0F0h
add al, 010h
and al, 0F0h
or al, cl
mov byte ptr [edi + 9], al
loc_4cdd18:
dec dword ptr [esp + 018h]
jne near ptr loc_4cdc92
mov bl, byte ptr [esi + 023h]
or bl, dl
push esi
mov byte ptr [esi + 023h], bl
call near ptr _Z15RwTextureCreateP8RwRaster
mov edi, eax
add esp, 4
test edi, edi
je near ptr loc_4cddc1
mov al, byte ptr [esp + 03Ch]
mov byte ptr [edi + 050h], al
mov ecx, dword ptr [esp + 03Ch]
mov ebx, dword ptr [edi + 050h]
sar ecx, 8
shl ecx, 8
xor ecx, ebx
and ecx, 0F00h
mov edx, ebx
xor edx, ecx
mov dword ptr [edi + 050h], edx
mov eax, edx
mov edx, dword ptr [esp + 03Ch]
sar edx, 0Ch
shl edx, 0Ch
xor edx, eax
and edx, 0F000h
xor edx, eax
lea eax, [esp + 040h]
push eax
push edi
mov dword ptr [edi + 050h], edx
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
lea ecx, [esp + 068h]
push ecx
push edi
call near ptr _RwTextureSetMaskName
mov edx, dword ptr [esp + 098h]
add esp, 010h
mov dword ptr [edx], edi
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 070h
ret
loc_4cdda8:
push esi
loc_4cdda9:
call near ptr _Z14RwRasterUnlockP8RwRaster
push esi
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 8
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 070h
ret
loc_4cddc1:
push esi
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
loc_4cddca:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 070h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
