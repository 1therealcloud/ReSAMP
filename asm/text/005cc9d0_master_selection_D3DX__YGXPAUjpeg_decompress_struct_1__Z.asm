.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jinit_color_deconverter@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?jinit_d_coef_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@H@Z:near
extern ?jinit_d_main_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@H@Z:near
extern ?jinit_d_post_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@H@Z:near
extern ?jinit_huff_decoder@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?jinit_inverse_dct@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?jinit_upsampler@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?jpeg_calc_output_dimensions@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?prepare_range_limit_table@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
public ?master_selection@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5cca03
public loc_5cca0c
public loc_5cca2c
public loc_5cca3b
public loc_5cca3f
public loc_5cca51
public loc_5cca5b
public loc_5cca68
public loc_5cca81
public loc_5cca8c
public loc_5cca97
public loc_5ccaa5
public loc_5ccab4
public loc_5ccad7
public loc_5ccaea
public loc_5ccaef
public loc_5ccb09
public loc_5ccb0e
public loc_5ccb2d
.text segment byte public use32 'CODE'
?master_selection@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
push ecx
push ebx
push edi
mov edi, dword ptr [esi + 0180h]
push esi
call near ptr ?jpeg_calc_output_dimensions@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
add esp, 4
mov eax, esi
call near ptr ?prepare_range_limit_table@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
xor ebx, ebx
mov dword ptr [edi + 0Ch], ebx
mov byte ptr [edi + 010h], bl
mov dword ptr [edi + 014h], ebx
mov dword ptr [edi + 018h], ebx
mov al, byte ptr [esi + 04Ah]
db 03Ah,0C3h ; cmp al, bl
je short loc_5cca03
cmp byte ptr [esi + 040h], bl
jne short loc_5cca0c
loc_5cca03:
mov byte ptr [esi + 058h], bl
mov byte ptr [esi + 059h], bl
mov byte ptr [esi + 05Ah], bl
loc_5cca0c:
db 03Ah,0C3h ; cmp al, bl
push ebp
mov ebp, 030h
je short loc_5cca68
cmp byte ptr [esi + 041h], bl
je short loc_5cca2c
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 02Fh
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5cca2c:
cmp dword ptr [esi + 064h], 3
je short loc_5cca81
mov byte ptr [esi + 059h], bl
mov byte ptr [esi + 05Ah], bl
mov dword ptr [esi + 074h], ebx
loc_5cca3b:
mov byte ptr [esi + 058h], 1
loc_5cca3f:
cmp byte ptr [esi + 058h], bl
je short loc_5cca51
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], ebp
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5cca51:
cmp byte ptr [esi + 05Ah], bl
jne short loc_5cca5b
cmp byte ptr [esi + 059h], bl
je short loc_5cca68
loc_5cca5b:
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], ebp
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5cca68:
cmp byte ptr [esi + 041h], bl
jne short loc_5ccab4
cmp byte ptr [edi + 010h], bl
push esi
je short loc_5cca97
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], ebp
mov ecx, dword ptr [esi]
call dword ptr [ecx]
add esp, 4
jmp short loc_5ccaa5
loc_5cca81:
cmp dword ptr [esi + 074h], ebx
je short loc_5cca8c
mov byte ptr [esi + 059h], 1
jmp short loc_5cca3f
loc_5cca8c:
cmp byte ptr [esi + 050h], bl
je short loc_5cca3b
mov byte ptr [esi + 05Ah], 1
jmp short loc_5cca3f
loc_5cca97:
call near ptr ?jinit_color_deconverter@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
push esi
call near ptr ?jinit_upsampler@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
add esp, 8
loc_5ccaa5:
xor edx, edx
mov dl, byte ptr [esi + 05Ah]
push edx
push esi
call near ptr ?jinit_d_post_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@H@Z
add esp, 8
loc_5ccab4:
push esi
call near ptr ?jinit_inverse_dct@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov al, byte ptr [esi + 0C9h]
add esp, 4
db 03Ah,0C3h ; cmp al, bl
push esi
je short loc_5ccad7
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 1
mov ecx, dword ptr [esi]
call dword ptr [ecx]
jmp short loc_5ccaef
loc_5ccad7:
cmp byte ptr [esi + 0C8h], bl
je short loc_5ccaea
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], ebp
mov eax, dword ptr [esi]
call dword ptr [eax]
jmp short loc_5ccaef
loc_5ccaea:
call near ptr ?jinit_huff_decoder@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
loc_5ccaef:
mov ecx, dword ptr [esi + 0190h]
mov al, byte ptr [ecx + 010h]
add esp, 4
db 03Ah,0C3h ; cmp al, bl
pop ebp
jne short loc_5ccb09
cmp byte ptr [esi + 040h], bl
mov byte ptr [esp + 8], bl
je short loc_5ccb0e
loc_5ccb09:
mov byte ptr [esp + 8], 1
loc_5ccb0e:
mov edx, dword ptr [esp + 8]
push edx
push esi
call near ptr ?jinit_d_coef_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@H@Z
mov al, byte ptr [esi + 041h]
add esp, 8
db 03Ah,0C3h ; cmp al, bl
jne short loc_5ccb2d
push ebx
push esi
call near ptr ?jinit_d_main_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@H@Z
add esp, 8
loc_5ccb2d:
mov eax, dword ptr [esi + 4]
push esi
call dword ptr [eax + 018h]
mov ecx, dword ptr [esi + 0190h]
push esi
call dword ptr [ecx + 8]
add esp, 8
pop edi
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
