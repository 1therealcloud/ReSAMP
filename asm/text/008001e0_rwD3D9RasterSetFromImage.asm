.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9Raster24_32LinearSetFromImage:near
extern _D3D9RasterPalletizedSetFromImage:near
extern _D3D9SelectConvertFn:near
extern _RwImageCreateResample:near
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z14RwRasterUnlockP8RwRaster:near
extern _Z19RwRasterLockPaletteP8RwRasteri:near
extern _Z21RwRasterUnlockPaletteP8RwRaster:near
extern _Z8_rwerroriz:near
extern __RwD3D9RasterExtOffset:byte
extern __rwD3D9ImageFindFormat:near
extern __rwD3D9PixelFormatInfo:byte
extern aConversionToCom:byte
extern unk_85c675:byte
public __rwD3D9RasterSetFromImage
public loc_80023d
public loc_80026d
public loc_80028b
public loc_800291
public loc_80029b
public loc_8002b3
public loc_8002c7
public loc_8002d7
public loc_8002ed
public loc_800309
public loc_80030e
public loc_800325
public loc_800343
public loc_80035d
public loc_800369
public loc_8003a4
public loc_8003b8
public loc_8003d4
public loc_800419
public loc_80042a
public loc_80043e
public loc_80045a
public loc_8004a0
public loc_8004b1
public loc_8004c5
public loc_8004e1
public loc_800535
public loc_800546
public loc_80055a
public loc_800576
public loc_8005c0
public loc_8005d1
public loc_8005f4
public loc_80061a
public loc_80063c
public loc_800651
public loc_800670
public loc_80068e
public loc_8006ad
public loc_8006b9
public loc_8006d5
public loc_8006ee
public loc_8006f8
public loc_800701
public loc_80071d
public loc_800720
public loc_800739
public loc_80074a
public loc_80075c
public loc_80076c
public loc_800780
public loc_800800
.text segment byte public use32 'CODE'
__rwD3D9RasterSetFromImage:
sub esp, 0220h
push ebx
xor eax, eax
push ebp
push esi
mov esi, dword ptr [esp + 0230h]
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], eax
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
push edi
lea edi, [eax + esi*1]
mov al, byte ptr [eax + esi*1 + 0Ah]
test al, 0F0h
je short loc_80023d
push offset aConversionToCom
push 2
mov dword ptr [esp + 030h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 030h]
mov dword ptr [esp + 034h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0220h
ret
loc_80023d:
mov al, byte ptr [esi + 020h]
mov ebx, dword ptr [esp + 0238h]
xor edx, edx
mov dh, byte ptr [esi + 023h]
test al, al
mov ebp, edx
jne short loc_80026d
push ebx
call near ptr __rwD3D9ImageFindFormat
sar eax, 8
add esp, 4
and eax, 0Fh
mov al, byte ptr [eax*8 + unk_85c675]
mov byte ptr [edi + 8], al
jmp short loc_80029b
loc_80026d:
mov eax, dword ptr [edi + 018h]
cmp eax, 029h
jne short loc_800291
mov ecx, ebp
and ecx, 0F00h
cmp ecx, 0500h
jne short loc_80028b
mov byte ptr [edi + 8], 1
jmp short loc_80029b
loc_80028b:
mov byte ptr [edi + 8], 0
jmp short loc_80029b
loc_800291:
mov dl, byte ptr [eax*4 + __rwD3D9PixelFormatInfo]
mov byte ptr [edi + 8], dl
loc_80029b:
mov al, byte ptr [edi + 8]
test al, al
je short loc_8002b3
mov eax, dword ptr [esi]
cmp esi, eax
je short loc_8002b3
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
mov byte ptr [eax + ecx*1 + 8], 1
loc_8002b3:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [ebx + 4]
cmp eax, ecx
jne short loc_8002c7
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [ebx + 8]
cmp edx, ecx
je short loc_8002d7
loc_8002c7:
mov ecx, dword ptr [esi + 010h]
push ecx
push eax
push ebx
call near ptr _RwImageCreateResample
add esp, 0Ch
mov ebx, eax
loc_8002d7:
mov al, byte ptr [esi + 022h]
mov dword ptr [esp + 014h], ebx
test al, 4
je short loc_8002ed
mov edi, 1
mov dword ptr [esp + 018h], edi
jmp short loc_80030e
loc_8002ed:
push 5
push 0
push esi
call near ptr _Z12RwRasterLockP8RwRasterhi
add esp, 0Ch
test eax, eax
jne short loc_800309
pop edi
pop esi
pop ebp
pop ebx
add esp, 0220h
ret
loc_800309:
mov edi, 1
loc_80030e:
mov eax, ebp
and eax, 06000h
mov dword ptr [esp + 028h], eax
je short loc_800325
test byte ptr [esi + 022h], 010h
db 074h,022h ; je 0x800343
mov dword ptr [esp + 01Ch], edi
loc_800325:
mov eax, dword ptr [esi + 014h]
add eax, -4
cmp eax, 07Ch
db 0Fh,087h,0CDh,03h,00h,00h ; ja 0x800701
xor edx, edx
db 08Ah,090h ; mov dl, byte ptr [eax + 0x800780]
dd offset loc_800780
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x80076c]
dd offset loc_80076c
loc_800343:
push 5
push esi
call near ptr _Z19RwRasterLockPaletteP8RwRasteri
add esp, 8
test eax, eax
db 075h,0D3h ; jne 0x800325
pop edi
pop esi
pop ebp
pop ebx
add esp, 0220h
ret
loc_80035d:
push ebx
push esi
call near ptr _D3D9RasterPalletizedSetFromImage
db 0E9h,0B4h,03h,00h,00h ; jmp 0x80071d
loc_800369:
mov eax, dword ptr [ebx + 0Ch]
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
cmp eax, 4
db 0Fh,084h,0D6h,02h,00h,00h ; je 0x800651
cmp eax, 8
db 0Fh,084h,0CDh,02h,00h,00h ; je 0x800651
cmp eax, 020h
db 0Fh,085h,093h,03h,00h,00h ; jne 0x800720
mov eax, dword ptr [ecx + esi*1 + 018h]
lea ecx, [eax - 017h]
cmp ecx, 3
db 0Fh,087h,034h,02h,00h,00h ; ja 0x8005d1
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x800800]
dd offset loc_800800
loc_8003a4:
mov eax, dword ptr [esi + 010h]
xor ebp, ebp
test eax, eax
mov dword ptr [esp + 010h], ebp
jle near ptr loc_800720
mov edx, dword ptr [esi + 0Ch]
loc_8003b8:
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [ebx + 014h]
imul eax, ebp
add eax, ecx
mov ecx, dword ptr [esi + 018h]
imul ecx, ebp
mov edi, dword ptr [esi + 4]
add ecx, edi
xor edi, edi
test edx, edx
jle short loc_800419
loc_8003d4:
mov dl, byte ptr [eax]
mov dword ptr [esp + 014h], ebx
mov bl, byte ptr [eax + 1]
and dl, 0F8h
movzx dx, dl
and bl, 0F8h
add eax, 4
movzx bp, bl
mov bl, byte ptr [eax - 2]
add ecx, 2
shl edx, 5
shr bl, 3
or edx, ebp
movzx bp, bl
shl edx, 2
mov ebx, dword ptr [esp + 014h]
or edx, ebp
mov word ptr [ecx - 2], dx
mov edx, dword ptr [esi + 0Ch]
inc edi
cmp edi, edx
jl short loc_8003d4
mov ebp, dword ptr [esp + 010h]
loc_800419:
mov eax, dword ptr [esi + 010h]
inc ebp
cmp ebp, eax
mov dword ptr [esp + 010h], ebp
jl short loc_8003b8
jmp near ptr loc_800720
loc_80042a:
mov eax, dword ptr [esi + 010h]
xor ebp, ebp
test eax, eax
mov dword ptr [esp + 010h], ebp
jle near ptr loc_800720
mov edx, dword ptr [esi + 0Ch]
loc_80043e:
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [ebx + 014h]
imul eax, ebp
add eax, ecx
mov ecx, dword ptr [esi + 018h]
imul ecx, ebp
mov edi, dword ptr [esi + 4]
add ecx, edi
xor edi, edi
test edx, edx
jle short loc_8004a0
loc_80045a:
movzx dx, byte ptr [eax]
mov dword ptr [esp + 014h], ebx
mov bl, byte ptr [eax + 1]
and bl, 0FCh
and edx, 0FFF8h
movzx bp, bl
mov bl, byte ptr [eax + 2]
add eax, 4
shl edx, 5
shr bl, 3
or edx, ebp
add ecx, 2
movzx bp, bl
shl edx, 3
mov ebx, dword ptr [esp + 014h]
or edx, ebp
mov word ptr [ecx - 2], dx
mov edx, dword ptr [esi + 0Ch]
inc edi
cmp edi, edx
jl short loc_80045a
mov ebp, dword ptr [esp + 010h]
loc_8004a0:
mov eax, dword ptr [esi + 010h]
inc ebp
cmp ebp, eax
mov dword ptr [esp + 010h], ebp
jl short loc_80043e
jmp near ptr loc_800720
loc_8004b1:
mov eax, dword ptr [esi + 010h]
xor ebp, ebp
test eax, eax
mov dword ptr [esp + 010h], ebp
jle near ptr loc_800720
mov edx, dword ptr [esi + 0Ch]
loc_8004c5:
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [ebx + 014h]
imul eax, ebp
add eax, ecx
mov ecx, dword ptr [esi + 018h]
imul ecx, ebp
mov edi, dword ptr [esi + 4]
add ecx, edi
xor edi, edi
test edx, edx
jle short loc_800535
loc_8004e1:
movzx dx, byte ptr [eax + 3]
mov dword ptr [esp + 014h], ebx
mov bl, byte ptr [eax]
and bl, 0F8h
and edx, 0FF80h
movzx bp, bl
mov bl, byte ptr [eax + 1]
add edx, edx
and bl, 0F8h
or edx, ebp
movzx bp, bl
mov bl, byte ptr [eax + 2]
add eax, 4
shl edx, 5
shr bl, 3
or edx, ebp
add ecx, 2
movzx bp, bl
shl edx, 2
mov ebx, dword ptr [esp + 014h]
or edx, ebp
mov word ptr [ecx - 2], dx
mov edx, dword ptr [esi + 0Ch]
inc edi
cmp edi, edx
jl short loc_8004e1
mov ebp, dword ptr [esp + 010h]
loc_800535:
mov eax, dword ptr [esi + 010h]
inc ebp
cmp ebp, eax
mov dword ptr [esp + 010h], ebp
jl short loc_8004c5
jmp near ptr loc_800720
loc_800546:
mov eax, dword ptr [esi + 010h]
xor edx, edx
test eax, eax
mov dword ptr [esp + 010h], edx
jle near ptr loc_800720
mov ecx, dword ptr [esi + 0Ch]
loc_80055a:
mov eax, dword ptr [ebx + 010h]
mov edi, dword ptr [ebx + 014h]
imul eax, edx
add eax, edi
mov edi, dword ptr [esi + 018h]
imul edi, edx
mov ebp, dword ptr [esi + 4]
add edi, ebp
xor ebp, ebp
test ecx, ecx
jle short loc_8005c0
loc_800576:
movzx cx, byte ptr [eax + 3]
mov dl, byte ptr [eax]
mov bl, byte ptr [eax + 2]
and dl, 0F0h
and ecx, 0FFF0h
movzx dx, dl
shl ecx, 4
or ecx, edx
mov dl, byte ptr [eax + 1]
and dl, 0F0h
add eax, 4
shr bl, 4
or dl, bl
add edi, 2
movzx dx, dl
shl ecx, 4
or ecx, edx
inc ebp
mov word ptr [edi - 2], cx
mov ecx, dword ptr [esi + 0Ch]
cmp ebp, ecx
jl short loc_800576
mov edx, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 014h]
loc_8005c0:
mov eax, dword ptr [esi + 010h]
inc edx
cmp edx, eax
mov dword ptr [esp + 010h], edx
jl short loc_80055a
jmp near ptr loc_800720
loc_8005d1:
push eax
call near ptr _D3D9SelectConvertFn
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esi + 010h]
add esp, 4
mov dword ptr [esp + 010h], 0
test eax, eax
jle near ptr loc_800720
mov eax, dword ptr [esi + 0Ch]
loc_8005f4:
mov edi, dword ptr [ebx + 010h]
mov ecx, dword ptr [esp + 010h]
imul edi, ecx
mov ebp, dword ptr [ebx + 014h]
mov edx, dword ptr [esi + 4]
add edi, ebp
mov ebp, dword ptr [esi + 018h]
imul ebp, ecx
add ebp, edx
mov dword ptr [esp + 014h], 0
test eax, eax
jle short loc_80063c
loc_80061a:
push edi
call dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 018h]
mov word ptr [ebp], ax
mov eax, dword ptr [esi + 0Ch]
add esp, 4
add edi, 4
add ebp, 2
inc ecx
cmp ecx, eax
mov dword ptr [esp + 014h], ecx
jl short loc_80061a
loc_80063c:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esi + 010h]
inc ecx
cmp ecx, edx
mov dword ptr [esp + 010h], ecx
jl short loc_8005f4
jmp near ptr loc_800720
loc_800651:
mov eax, dword ptr [ecx + esi*1 + 018h]
push eax
call near ptr _D3D9SelectConvertFn
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [ebx + 0Ch]
add esp, 4
xor edi, edi
cmp eax, 4
lea ebp, [esp + 030h]
jne short loc_80068e
loc_800670:
mov ecx, dword ptr [ebx + 018h]
add ecx, edi
push ecx
call dword ptr [esp + 018h]
mov word ptr [ebp], ax
add edi, 4
add esp, 4
add ebp, 2
cmp edi, 040h
jl short loc_800670
jmp short loc_8006ad
loc_80068e:
mov edx, dword ptr [ebx + 018h]
add edx, edi
push edx
call dword ptr [esp + 018h]
mov word ptr [ebp], ax
add edi, 4
add esp, 4
add ebp, 2
cmp edi, 0400h
jl short loc_80068e
loc_8006ad:
mov eax, dword ptr [esi + 010h]
xor ebp, ebp
test eax, eax
jle short loc_800720
mov edx, dword ptr [esi + 0Ch]
loc_8006b9:
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [ebx + 014h]
imul eax, ebp
add eax, ecx
mov ecx, dword ptr [esi + 018h]
imul ecx, ebp
mov edi, dword ptr [esi + 4]
add ecx, edi
xor edi, edi
test edx, edx
jle short loc_8006ee
loc_8006d5:
xor edx, edx
add ecx, 2
mov dl, byte ptr [eax]
inc eax
inc edi
mov dx, word ptr [esp + edx*2 + 030h]
mov word ptr [ecx - 2], dx
mov edx, dword ptr [esi + 0Ch]
cmp edi, edx
jl short loc_8006d5
loc_8006ee:
mov eax, dword ptr [esi + 010h]
inc ebp
cmp ebp, eax
jl short loc_8006b9
jmp short loc_800720
loc_8006f8:
push ebx
push esi
call near ptr _D3D9Raster24_32LinearSetFromImage
jmp short loc_80071d
loc_800701:
push 08000000Ch
mov dword ptr [esp + 024h], edi
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 028h], eax
lea eax, [esp + 024h]
push eax
call near ptr _Z10RwErrorSetP7RwError
loc_80071d:
add esp, 8
loc_800720:
mov eax, dword ptr [esp + 028h]
test eax, eax
je short loc_800739
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jne short loc_800739
push esi
call near ptr _Z21RwRasterUnlockPaletteP8RwRaster
add esp, 4
loc_800739:
mov eax, dword ptr [esp + 018h]
test eax, eax
jne short loc_80074a
push esi
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 4
loc_80074a:
cmp ebx, dword ptr [esp + 0238h]
je short loc_80075c
push ebx
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
loc_80075c:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 0220h
ret
loc_80076c:
dd offset loc_80035d
dd offset loc_800369
dd offset loc_8006f8
dd offset loc_800720
dd offset loc_800701
loc_800780:
db 00h,04h,04h,04h,00h,04h,04h,04h,04h,04h,04h,04h,01h,04h,04h,04h
db 04h,04h,04h,04h,02h,04h,04h,04h,04h,04h,04h,04h,02h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,03h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,03h,08Dh,049h,00h
loc_800800:
dd offset loc_80042a
dd offset loc_8003a4
dd offset loc_8004b1
dd offset loc_800546
.text ends
end
