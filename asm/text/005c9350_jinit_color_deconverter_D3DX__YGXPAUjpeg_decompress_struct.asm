.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?build_ycc_rgb_table@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?gray_rgb_convert@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z:near
extern ?grayscale_convert@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z:near
extern ?null_convert@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z:near
extern ?start_pass_dcolor@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?ycc_rgb_convert_mmx@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z:near
extern ?ycck_rgb_convert@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z:near
public ?jinit_color_deconverter@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5c9381
public loc_5c9389
public loc_5c939f
public loc_5c93b5
public loc_5c93bb
public loc_5c93c9
public loc_5c93cc
public loc_5c93fb
public loc_5c941d
public loc_5c942e
public loc_5c9444
public loc_5c9463
public loc_5c9471
public loc_5c9484
public loc_5c9498
public loc_5c94ab
public loc_5c94c0
public loc_5c94d6
public loc_5c94e7
public loc_5c94f0
.text segment byte public use32 'CODE'
?jinit_color_deconverter@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
push edi
push 018h
push 1
push esi
call dword ptr [eax]
mov edi, eax
mov dword ptr [esi + 01A4h], edi
mov dword ptr [edi], offset ?start_pass_dcolor@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov eax, dword ptr [esi + 028h]
add esp, 0Ch
dec eax
cmp eax, 4
db 077h,03Bh ; ja 0x5c93b5
db 0FFh,024h,085h,0F0h,094h,05Ch,00h ; jmp dword ptr [eax*4 + 0x5c94f0]
loc_5c9381:
cmp dword ptr [esi + 024h], 1
je short loc_5c93cc
jmp short loc_5c93bb
loc_5c9389:
cmp dword ptr [esi + 024h], 3
je short loc_5c93cc
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 0Ah
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
jmp short loc_5c93c9
loc_5c939f:
cmp dword ptr [esi + 024h], 4
je short loc_5c93cc
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 0Ah
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
jmp short loc_5c93c9
loc_5c93b5:
cmp dword ptr [esi + 024h], 1
jge short loc_5c93cc
loc_5c93bb:
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 0Ah
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
loc_5c93c9:
add esp, 4
loc_5c93cc:
mov ecx, dword ptr [esi + 02Ch]
mov eax, ecx
dec eax
je near ptr loc_5c9484
dec eax
je short loc_5c9444
sub eax, 2
je short loc_5c93fb
cmp ecx, dword ptr [esi + 028h]
jne near ptr loc_5c9498
mov eax, dword ptr [esi + 024h]
mov dword ptr [esi + 064h], eax
mov dword ptr [edi + 4], offset ?null_convert@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z
jmp near ptr loc_5c94d6
loc_5c93fb:
mov eax, dword ptr [esi + 028h]
cmp eax, 5
mov dword ptr [esi + 064h], 4
jne short loc_5c941d
mov eax, esi
mov dword ptr [edi + 4], offset ?ycck_rgb_convert@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z
call near ptr ?build_ycc_rgb_table@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
jmp near ptr loc_5c94d6
loc_5c941d:
cmp eax, 4
jne short loc_5c942e
mov dword ptr [edi + 4], offset ?null_convert@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z
jmp near ptr loc_5c94d6
loc_5c942e:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 01Bh
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
jmp near ptr loc_5c94d6
loc_5c9444:
mov eax, dword ptr [esi + 028h]
cmp eax, 3
mov dword ptr [esi + 064h], 4
jne short loc_5c9463
mov eax, esi
mov dword ptr [edi + 4], offset ?ycc_rgb_convert_mmx@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z
call near ptr ?build_ycc_rgb_table@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
jmp short loc_5c94d6
loc_5c9463:
cmp eax, 1
jne short loc_5c9471
mov dword ptr [edi + 4], offset ?gray_rgb_convert@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z
jmp short loc_5c94d6
loc_5c9471:
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 01Bh
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
jmp short loc_5c94d6
loc_5c9484:
mov eax, dword ptr [esi + 028h]
mov ecx, 1
cmp eax, ecx
mov dword ptr [esi + 064h], ecx
je short loc_5c94ab
cmp eax, 3
je short loc_5c94ab
loc_5c9498:
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 01Bh
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
jmp short loc_5c94d6
loc_5c94ab:
mov dword ptr [edi + 4], offset ?grayscale_convert@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z
cmp dword ptr [esi + 024h], ecx
mov eax, ecx
jle short loc_5c94d6
mov ecx, 054h
mov edi, edi
loc_5c94c0:
mov edx, dword ptr [esi + 0C4h]
mov byte ptr [ecx + edx*1 + 030h], 0
mov edx, dword ptr [esi + 024h]
inc eax
add ecx, 054h
cmp eax, edx
jl short loc_5c94c0
loc_5c94d6:
mov al, byte ptr [esi + 04Ah]
test al, al
je short loc_5c94e7
pop edi
mov dword ptr [esi + 068h], 1
pop esi
ret
loc_5c94e7:
mov eax, dword ptr [esi + 064h]
pop edi
mov dword ptr [esi + 068h], eax
pop esi
ret
loc_5c94f0:
dd offset loc_5c9381
db 089h,093h,05Ch,00h,089h,093h,05Ch,00h,09Fh,093h,05Ch,00h,09Fh,093h,05Ch,00h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
