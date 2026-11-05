.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9CurrentRasterTarget:byte
extern __RwD3D9RasterExtOffset:byte
extern __RwD3DDevice:byte
extern __rwD3D9PixelToRGB:near
extern __rwD3D9RGBToPixel:near
extern __rwD3D9RasterLock:near
extern __rwD3D9RasterUnlock:near
extern __rwD3D9SetDepthStencilSurface:near
extern __rwD3D9SetRenderTarget:near
extern unk_c97c2c:byte
extern unk_c97c30:byte
public _D3D9RasterClearGeneric
public loc_4caec3
public loc_4caef7
public loc_4caefb
public loc_4caf77
public loc_4caff3
public loc_4caff7
public loc_4cb01a
public loc_4cb05b
public loc_4cb097
public loc_4cb0b1
public loc_4cb0c2
public loc_4cb0cf
public loc_4cb0e4
public loc_4cb100
public loc_4cb113
public loc_4cb120
public loc_4cb130
public loc_4cb180
public loc_4cb1da
public loc_4cb235
public loc_4cb28e
public loc_4cb2e9
public loc_4cb2ed
public loc_4cb307
public loc_4cb320
public loc_4cb337
public loc_4cb342
public loc_4cb34a
public loc_4cb34f
public loc_4cb367
public loc_4cb370
public loc_4cb3a9
public loc_4cb3ad
public loc_4cb3b0
public loc_4cb3e0
public loc_4cb3eb
public loc_4cb413
public loc_4cb415
public loc_4cb48e
public loc_4cb49c
.text segment byte public use32 'CODE'
_D3D9RasterClearGeneric:
mov eax, dword ptr ds:[__RwD3D9CurrentRasterTarget]
movzx ecx, byte ptr [eax + 020h]
mov edx, dword ptr [esp + 4]
sub esp, 050h
cmp ecx, 5
push ebx
push ebp
push edi
db 0Fh,087h,0ABh,04h,00h,00h ; ja 0x4cb367
db 0FFh,024h,08Dh,09Ch,0B4h,04Ch,00h ; jmp dword ptr [ecx*4 + 0x4cb49c]
loc_4caec3:
cmp dword ptr [eax + 014h], 020h
je short loc_4caef7
xor ecx, ecx
mov ch, byte ptr [eax + 023h]
lea edx, [esp + 060h]
lea eax, [esp + 024h]
push ecx
push edx
push eax
call near ptr __rwD3D9PixelToRGB
push 0500h
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 03Ch]
push edx
call near ptr __rwD3D9RGBToPixel
add esp, 018h
jmp short loc_4caefb
loc_4caef7:
mov dword ptr [esp + 028h], edx
loc_4caefb:
mov eax, dword ptr ds:[unk_c97c30]
push eax
push 0
call near ptr __rwD3D9SetRenderTarget
mov ecx, dword ptr ds:[unk_c97c2c]
push ecx
call near ptr __rwD3D9SetDepthStencilSurface
mov ecx, dword ptr ds:[__RwD3D9CurrentRasterTarget]
movsx eax, word ptr [ecx + 01Ch]
mov edx, dword ptr [esi]
mov ebp, dword ptr [esi + 4]
add eax, edx
mov edx, dword ptr [esi + 8]
add esp, 0Ch
add edx, eax
mov dword ptr [esp + 02Ch], eax
movsx ecx, word ptr [ecx + 01Eh]
mov eax, dword ptr [esi + 0Ch]
push 0
push 03F800000h
mov dword ptr [esp + 03Ch], edx
mov edx, dword ptr [esp + 030h]
push edx
add ecx, ebp
push 1
add eax, ecx
lea edx, [esp + 03Ch]
push edx
mov dword ptr [esp + 04Ch], eax
mov eax, dword ptr ds:[__RwD3DDevice]
push 1
mov dword ptr [esp + 048h], ecx
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 0ACh]
pop edi
pop ebp
mov eax, 1
pop ebx
add esp, 050h
ret
loc_4caf77:
mov edi, dword ptr [eax]
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
mov al, byte ptr [edi + ecx*1 + 9]
add edi, ecx
lea edx, [esp + 03Ch]
push edx
test al, 0Fh
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax]
push 0
push eax
call dword ptr [ecx + 044h]
mov eax, dword ptr [esp + 048h]
test eax, eax
jne near ptr loc_4cb05b
mov ecx, dword ptr ds:[__RwD3D9CurrentRasterTarget]
xor eax, eax
mov ah, byte ptr [ecx + 023h]
lea edx, [esp + 060h]
push eax
push edx
lea eax, [esp + 02Ch]
push eax
call near ptr __rwD3D9PixelToRGB
push 0500h
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 034h]
push edx
call near ptr __rwD3D9RGBToPixel
mov al, byte ptr [edi + 9]
mov edi, dword ptr [edi]
mov ecx, dword ptr [edi]
add esp, 018h
test al, 0Fh
lea edx, [esp + 028h]
push edx
push 0
je short loc_4caff3
movzx eax, al
shr eax, 4
push eax
push edi
call dword ptr [ecx + 048h]
jmp short loc_4caff7
loc_4caff3:
push edi
call dword ptr [ecx + 048h]
loc_4caff7:
mov ecx, dword ptr ds:[__RwD3D9CurrentRasterTarget]
movsx eax, word ptr [ecx + 01Ch]
mov ebp, dword ptr [esi]
mov edx, dword ptr [esi + 8]
add eax, ebp
add edx, eax
mov dword ptr [esp + 02Ch], eax
movsx ecx, word ptr [ecx + 01Eh]
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [esp + 020h]
loc_4cb01a:
mov ebx, dword ptr [esi + 4]
mov eax, dword ptr [esi + 0Ch]
push edx
add ecx, ebx
add eax, ecx
lea edx, [esp + 030h]
push edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [esp + 040h], eax
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov dword ptr [esp + 03Ch], ecx
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 08Ch]
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
pop edi
pop ebp
mov eax, 1
pop ebx
add esp, 050h
ret
loc_4cb05b:
mov edx, dword ptr ds:[__RwD3D9CurrentRasterTarget]
push 1
push edx
lea eax, [esp + 030h]
push eax
xor edi, edi
call near ptr __rwD3D9RasterLock
add esp, 0Ch
test eax, eax
je near ptr loc_4cb367
mov ebp, dword ptr ds:[__RwD3D9CurrentRasterTarget]
mov eax, dword ptr [ebp + 014h]
cmp eax, 020h
jne short loc_4cb0cf
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jle near ptr loc_4cb34a
mov edx, dword ptr [esi + 8]
loc_4cb097:
mov ecx, dword ptr [esi + 4]
mov ebx, dword ptr [esp + 028h]
mov eax, dword ptr [esi]
add ecx, edi
imul ecx, dword ptr [ebp + 018h]
add ebx, ecx
xor ecx, ecx
test edx, edx
lea eax, [ebx + eax*4]
jle short loc_4cb0c2
loc_4cb0b1:
mov edx, dword ptr [esp + 060h]
mov dword ptr [eax], edx
mov edx, dword ptr [esi + 8]
add eax, 4
inc ecx
cmp ecx, edx
jl short loc_4cb0b1
loc_4cb0c2:
mov eax, dword ptr [esi + 0Ch]
inc edi
cmp edi, eax
jl short loc_4cb097
jmp near ptr loc_4cb34a
loc_4cb0cf:
cmp eax, 010h
jne short loc_4cb120
mov eax, dword ptr [esi + 0Ch]
xor edi, edi
test eax, eax
jle near ptr loc_4cb34a
mov edx, dword ptr [esi + 8]
loc_4cb0e4:
mov eax, dword ptr [esi + 4]
mov ebx, dword ptr [esp + 028h]
mov ecx, dword ptr [esi]
add eax, edi
imul eax, dword ptr [ebp + 018h]
add ebx, eax
lea eax, [ebx + ecx*2]
xor ecx, ecx
test edx, edx
jle short loc_4cb113
mov edi, edi
loc_4cb100:
mov dx, word ptr [esp + 060h]
mov word ptr [eax], dx
mov edx, dword ptr [esi + 8]
add eax, 2
inc ecx
cmp ecx, edx
jl short loc_4cb100
loc_4cb113:
mov eax, dword ptr [esi + 0Ch]
inc edi
cmp edi, eax
jl short loc_4cb0e4
jmp near ptr loc_4cb34a
loc_4cb120:
cmp eax, 8
jne near ptr loc_4cb34f
mov ebp, dword ptr [ebp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4cb130:
mov eax, ebp
mov ebp, dword ptr [eax]
cmp eax, ebp
jne short loc_4cb130
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
mov eax, dword ptr [eax + ecx*1 + 4]
mov ecx, dword ptr [esp + 060h]
movzx edi, cl
movzx ecx, ch
mov dword ptr [esp + 01Ch], ecx
mov cx, word ptr [esp + 062h]
mov dword ptr [esp + 018h], edi
movzx edi, cl
movzx ecx, ch
or edx, 0FFFFFFFFh
mov byte ptr [esp + 0Fh], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 024h], ecx
add eax, 6
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4cb180:
movzx ecx, byte ptr [eax - 5]
mov ebx, dword ptr [esp + 01Ch]
movzx edi, byte ptr [eax - 6]
mov ebp, dword ptr [esp + 018h]
sub ecx, ebx
movzx ebx, byte ptr [eax - 4]
mov dword ptr [esp + 010h], ecx
sub ebx, dword ptr [esp + 020h]
movzx ecx, byte ptr [eax - 3]
sub edi, ebp
sub ecx, dword ptr [esp + 024h]
mov ebp, ebx
imul ecx, ecx
imul ebp, ebx
mov ebx, dword ptr [esp + 010h]
add ecx, ebp
mov ebp, ebx
imul ebp, ebx
mov ebx, edi
imul ebx, edi
add ecx, ebp
add ecx, ebx
cmp ecx, edx
jae short loc_4cb1da
test ecx, ecx
mov bl, byte ptr [esp + 014h]
mov byte ptr [esp + 0Fh], bl
mov edx, ecx
je near ptr loc_4cb307
loc_4cb1da:
movzx ecx, byte ptr [eax - 1]
mov ebx, dword ptr [esp + 01Ch]
movzx edi, byte ptr [eax - 2]
mov ebp, dword ptr [esp + 018h]
sub ecx, ebx
movzx ebx, byte ptr [eax]
mov dword ptr [esp + 010h], ecx
sub ebx, dword ptr [esp + 020h]
movzx ecx, byte ptr [eax + 1]
sub edi, ebp
sub ecx, dword ptr [esp + 024h]
mov ebp, ebx
imul ecx, ecx
imul ebp, ebx
mov ebx, dword ptr [esp + 010h]
add ecx, ebp
mov ebp, ebx
imul ebp, ebx
mov ebx, edi
imul ebx, edi
add ecx, ebp
add ecx, ebx
cmp ecx, edx
jae short loc_4cb235
mov bl, byte ptr [esp + 014h]
inc bl
test ecx, ecx
mov byte ptr [esp + 0Fh], bl
mov edx, ecx
je near ptr loc_4cb307
loc_4cb235:
movzx ecx, byte ptr [eax + 3]
mov ebx, dword ptr [esp + 01Ch]
movzx edi, byte ptr [eax + 2]
mov ebp, dword ptr [esp + 018h]
sub ecx, ebx
movzx ebx, byte ptr [eax + 4]
mov dword ptr [esp + 010h], ecx
sub ebx, dword ptr [esp + 020h]
movzx ecx, byte ptr [eax + 5]
sub edi, ebp
sub ecx, dword ptr [esp + 024h]
mov ebp, ebx
imul ecx, ecx
imul ebp, ebx
mov ebx, dword ptr [esp + 010h]
add ecx, ebp
mov ebp, ebx
imul ebp, ebx
mov ebx, edi
imul ebx, edi
add ecx, ebp
add ecx, ebx
cmp ecx, edx
jae short loc_4cb28e
mov bl, byte ptr [esp + 014h]
add bl, 2
test ecx, ecx
mov byte ptr [esp + 0Fh], bl
mov edx, ecx
je short loc_4cb307
loc_4cb28e:
movzx ecx, byte ptr [eax + 7]
mov ebx, dword ptr [esp + 01Ch]
movzx edi, byte ptr [eax + 6]
mov ebp, dword ptr [esp + 018h]
sub ecx, ebx
movzx ebx, byte ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
sub ebx, dword ptr [esp + 020h]
movzx ecx, byte ptr [eax + 9]
sub edi, ebp
sub ecx, dword ptr [esp + 024h]
mov ebp, ebx
imul ecx, ecx
imul ebp, ebx
mov ebx, dword ptr [esp + 010h]
add ecx, ebp
mov ebp, ebx
imul ebp, ebx
mov ebx, edi
imul ebx, edi
add ecx, ebp
add ecx, ebx
cmp ecx, edx
jae short loc_4cb2e9
mov bl, byte ptr [esp + 014h]
add bl, 3
test ecx, ecx
mov byte ptr [esp + 0Fh], bl
mov edx, ecx
je short loc_4cb307
jmp short loc_4cb2ed
loc_4cb2e9:
mov bl, byte ptr [esp + 0Fh]
loc_4cb2ed:
mov edi, dword ptr [esp + 014h]
add edi, 4
add eax, 010h
cmp edi, 0100h
mov dword ptr [esp + 014h], edi
jb near ptr loc_4cb180
loc_4cb307:
mov eax, dword ptr [esi + 0Ch]
mov ebp, dword ptr ds:[__RwD3D9CurrentRasterTarget]
xor edi, edi
test eax, eax
jle short loc_4cb34a
mov edx, dword ptr [esi + 8]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4cb320:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
add eax, edi
imul eax, dword ptr [ebp + 018h]
add eax, ecx
add eax, dword ptr [esp + 028h]
xor ecx, ecx
test edx, edx
jle short loc_4cb342
loc_4cb337:
mov byte ptr [eax], bl
mov edx, dword ptr [esi + 8]
inc eax
inc ecx
cmp ecx, edx
jl short loc_4cb337
loc_4cb342:
mov eax, dword ptr [esi + 0Ch]
inc edi
cmp edi, eax
jl short loc_4cb320
loc_4cb34a:
mov edi, 1
loc_4cb34f:
mov edx, dword ptr [esp + 028h]
push 1
push ebp
push edx
call near ptr __rwD3D9RasterUnlock
add esp, 0Ch
test edi, edi
jne near ptr loc_4cb48e
loc_4cb367:
pop edi
pop ebp
xor eax, eax
pop ebx
add esp, 050h
ret
loc_4cb370:
cmp dword ptr [eax + 014h], 020h
je short loc_4cb3a9
xor ecx, ecx
mov ch, byte ptr [eax + 023h]
lea edx, [esp + 060h]
lea eax, [esp + 020h]
push ecx
push edx
push eax
call near ptr __rwD3D9PixelToRGB
push 0500h
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 038h]
push edx
call near ptr __rwD3D9RGBToPixel
mov eax, dword ptr ds:[__RwD3D9CurrentRasterTarget]
add esp, 018h
jmp short loc_4cb3ad
loc_4cb3a9:
mov dword ptr [esp + 024h], edx
loc_4cb3ad:
mov ecx, dword ptr [eax]
nop
loc_4cb3b0:
mov eax, ecx
mov ecx, dword ptr [eax]
cmp eax, ecx
jne short loc_4cb3b0
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
mov dl, byte ptr [eax + ecx*1 + 9]
test dl, 0Fh
mov eax, dword ptr [eax + ecx*1]
mov ecx, dword ptr [eax]
je short loc_4cb3e0
movzx edx, dl
lea edi, [esp + 028h]
push edi
push 0
shr edx, 4
push edx
push eax
call dword ptr [ecx + 048h]
jmp short loc_4cb3eb
loc_4cb3e0:
lea edx, [esp + 028h]
push edx
push 0
push eax
call dword ptr [ecx + 048h]
loc_4cb3eb:
mov ecx, dword ptr ds:[__RwD3D9CurrentRasterTarget]
movsx eax, word ptr [ecx + 01Ch]
mov ebp, dword ptr [esi]
mov edx, dword ptr [esi + 8]
add eax, ebp
add edx, eax
mov dword ptr [esp + 02Ch], eax
movsx ecx, word ptr [ecx + 01Eh]
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [esp + 024h]
jmp near ptr loc_4cb01a
loc_4cb413:
mov ecx, dword ptr [eax]
loc_4cb415:
mov eax, ecx
mov ecx, dword ptr [eax]
cmp eax, ecx
jne short loc_4cb415
mov edx, dword ptr ds:[__RwD3D9RasterExtOffset]
mov eax, dword ptr [eax + edx*1]
push eax
call near ptr __rwD3D9SetDepthStencilSurface
mov ecx, dword ptr ds:[__RwD3D9CurrentRasterTarget]
movsx eax, word ptr [ecx + 01Ch]
mov edx, dword ptr [esi]
mov ebp, dword ptr [esi + 4]
add esp, 4
add eax, edx
mov edx, dword ptr [esi + 8]
push 0
mov dword ptr [esp + 030h], eax
movsx ecx, word ptr [ecx + 01Eh]
push 03F800000h
add edx, eax
mov eax, dword ptr [esi + 0Ch]
push 0
add ecx, ebp
mov dword ptr [esp + 040h], edx
push 2
add eax, ecx
lea edx, [esp + 03Ch]
push edx
mov dword ptr [esp + 04Ch], eax
mov eax, dword ptr ds:[__RwD3DDevice]
push 1
mov dword ptr [esp + 048h], ecx
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 0ACh]
mov eax, dword ptr ds:[unk_c97c2c]
push eax
call near ptr __rwD3D9SetDepthStencilSurface
add esp, 4
loc_4cb48e:
pop edi
pop ebp
mov eax, 1
pop ebx
add esp, 050h
ret
db 08Bh,0FFh
loc_4cb49c:
dd offset loc_4caf77
db 013h,0B4h,04Ch,00h,0C3h,0AEh,04Ch,00h,067h,0B3h,04Ch,00h,077h,0AFh,04Ch,00h
db 070h,0B3h,04Ch,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
