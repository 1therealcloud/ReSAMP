.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern _Z14RwRasterUnlockP8RwRaster:near
extern _Z19RwRasterLockPaletteP8RwRasteri:near
extern _Z20RwRasterGetNumLevelsP8RwRaster:near
extern _Z21RwRasterUnlockPaletteP8RwRaster:near
extern __RwD3D9RasterExtOffset:byte
extern __rwD3D9NativeTextureGetSize:near
extern __rwStreamWriteVersionedChunkHeader:near
public __rwD3D9NativeTextureWrite
public loc_4cd51d
public loc_4cd584
public loc_4cd591
public loc_4cd5ea
public loc_4cd5f5
public loc_4cd600
public loc_4cd60b
public loc_4cd666
public loc_4cd699
public loc_4cd6b0
public loc_4cd6c4
public loc_4cd6d0
public loc_4cd711
public loc_4cd71d
public loc_4cd750
public loc_4cd78d
public loc_4cd7b5
public loc_4cd7df
public loc_4cd7e3
public loc_4cd7f8
.text segment byte public use32 'CODE'
__rwD3D9NativeTextureWrite:
sub esp, 088h
push ebx
push ebp
mov ebp, dword ptr [esp + 098h]
push 0
lea eax, [esp + 010h]
push ebp
push eax
call near ptr __rwD3D9NativeTextureGetSize
mov ebx, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 0A0h]
push 0FFFFh
push 036003h
sub ebx, 0Ch
push ebx
push 1
push ecx
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 020h
test eax, eax
jne short loc_4cd51d
pop ebp
pop ebx
add esp, 088h
ret
loc_4cd51d:
mov eax, dword ptr [ebp + 050h]
mov edx, eax
shr edx, 0Ch
and edx, 0Fh
mov ecx, eax
shr ecx, 8
and ecx, 0Fh
push esi
shl edx, 4
or edx, ecx
push edi
shl edx, 8
and eax, 0FFh
or edx, eax
mov dword ptr [esp + 054h], edx
mov dword ptr [esp + 050h], 9
lea esi, [ebp + 010h]
mov ecx, 8
lea edi, [esp + 058h]
rep movsd
lea esi, [ebp + 030h]
mov ecx, 8
lea edi, [esp + 078h]
push 048h
lea edx, [esp + 054h]
rep movsd
mov esi, dword ptr [esp + 0A0h]
push edx
push esi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_4cd591
loc_4cd584:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 088h
ret
loc_4cd591:
mov edi, dword ptr [ebp]
mov cx, word ptr [edi + 0Ch]
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
mov word ptr [esp + 024h], cx
mov dx, word ptr [edi + 010h]
lea ebp, [eax + edi*1]
xor eax, eax
mov word ptr [esp + 026h], dx
mov ah, byte ptr [edi + 023h]
push edi
sub ebx, 048h
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 020h], eax
mov cl, byte ptr [edi + 014h]
mov byte ptr [esp + 02Ch], cl
call near ptr _Z20RwRasterGetNumLevelsP8RwRaster
mov byte ptr [esp + 02Dh], al
mov dl, byte ptr [edi + 020h]
mov byte ptr [esp + 02Eh], dl
mov byte ptr [esp + 02Fh], 0
mov al, byte ptr [ebp + 8]
add esp, 4
test al, al
je short loc_4cd5ea
mov byte ptr [esp + 02Bh], 1
loc_4cd5ea:
test byte ptr [ebp + 9], 0Fh
je short loc_4cd5f5
or byte ptr [esp + 02Bh], 2
loc_4cd5f5:
test byte ptr [ebp + 0Ah], 0Fh
je short loc_4cd600
or byte ptr [esp + 02Bh], 4
loc_4cd600:
test byte ptr [ebp + 0Ah], 0F0h
je short loc_4cd60b
or byte ptr [esp + 02Bh], 8
loc_4cd60b:
mov eax, dword ptr [ebp + 018h]
push 010h
lea ecx, [esp + 020h]
push ecx
push esi
mov dword ptr [esp + 02Ch], eax
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
je near ptr loc_4cd584
mov eax, dword ptr [esp + 01Ch]
sub ebx, 010h
test ah, 040h
je short loc_4cd666
push 2
push edi
call near ptr _Z19RwRasterLockPaletteP8RwRasteri
push 080h
push eax
push esi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 014h
test eax, eax
je near ptr loc_4cd584
push edi
call near ptr _Z21RwRasterUnlockPaletteP8RwRaster
add esp, 4
sub ebx, 080h
jmp short loc_4cd699
loc_4cd666:
test ah, 020h
je short loc_4cd699
push 2
push edi
call near ptr _Z19RwRasterLockPaletteP8RwRasteri
push 0400h
push eax
push esi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 014h
test eax, eax
je near ptr loc_4cd584
push edi
call near ptr _Z21RwRasterUnlockPaletteP8RwRaster
add esp, 4
sub ebx, 0400h
loc_4cd699:
mov al, byte ptr [ebp + 9]
and al, 0Fh
mov dl, al
neg dl
mov byte ptr [ebp + 9], al
sbb edx, edx
and edx, 5
inc edx
mov dword ptr [esp + 014h], edx
nop
loc_4cd6b0:
mov al, byte ptr [esp + 029h]
xor esi, esi
test al, al
mov dword ptr [esp + 02Ch], esi
jbe near ptr loc_4cd7e3
jmp short loc_4cd6d0
loc_4cd6c4:
mov edi, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 02Ch]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4cd6d0:
push 2
push esi
push edi
call near ptr _Z12RwRasterLockP8RwRasterhi
mov edi, eax
add esp, 0Ch
test edi, edi
je near ptr loc_4cd584
mov al, byte ptr [ebp + 9]
lea edx, [esp + 030h]
push edx
test al, 0Fh
mov eax, dword ptr [ebp]
mov ecx, dword ptr [eax]
push esi
push eax
call dword ptr [ecx + 044h]
test byte ptr [ebp + 0Ah], 0F0h
je short loc_4cd711
mov eax, dword ptr [esp + 04Ch]
shr eax, 2
imul eax, dword ptr [ebp + 010h]
mov dword ptr [esp + 010h], eax
jmp short loc_4cd71d
loc_4cd711:
mov ecx, dword ptr [ebp + 010h]
imul ecx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 010h], ecx
loc_4cd71d:
mov eax, dword ptr [esp + 09Ch]
push 4
lea edx, [esp + 014h]
push edx
push eax
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
je near ptr loc_4cd584
mov esi, dword ptr [esp + 010h]
shr esi, 0Ah
sub ebx, 4
test esi, esi
je short loc_4cd78d
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4cd750:
mov ecx, dword ptr [esp + 09Ch]
push 0400h
push edi
push ecx
dec esi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
je near ptr loc_4cd584
mov edx, dword ptr [esp + 010h]
sub edx, 0400h
add edi, 0400h
sub ebx, 0400h
test esi, esi
mov dword ptr [esp + 010h], edx
jne short loc_4cd750
loc_4cd78d:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_4cd7b5
mov edx, eax
mov eax, dword ptr [esp + 09Ch]
push edx
push edi
push eax
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
je near ptr loc_4cd584
sub ebx, dword ptr [esp + 010h]
loc_4cd7b5:
mov ecx, dword ptr [esp + 018h]
push ecx
call near ptr _Z14RwRasterUnlockP8RwRaster
mov al, byte ptr [ebp + 0Ah]
add esp, 4
test al, 0Fh
jne short loc_4cd7df
mov eax, dword ptr [esp + 02Ch]
movzx edx, byte ptr [esp + 029h]
inc eax
cmp eax, edx
mov dword ptr [esp + 02Ch], eax
jl near ptr loc_4cd6c4
loc_4cd7df:
mov edi, dword ptr [esp + 018h]
loc_4cd7e3:
mov al, byte ptr [ebp + 9]
mov cl, al
and cl, 0Fh
je short loc_4cd7f8
and al, 0F0h
add al, 010h
and al, 0F0h
or al, cl
mov byte ptr [ebp + 9], al
loc_4cd7f8:
dec dword ptr [esp + 014h]
jne near ptr loc_4cd6b0
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 088h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
