.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_add_quant_table@D3DX@@YGXPAUjpeg_compress_struct@1@HPBIHH@Z:near
extern ?jpeg_default_colorspace@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?std_huff_tables@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern unk_86b350:byte
extern unk_86b450:byte
public ?jpeg_set_defaults@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c75b5
public loc_5c75d0
public loc_5c7610
public loc_5c7648
.text segment byte public use32 'CODE'
?jpeg_set_defaults@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
cmp dword ptr [esi + 014h], 064h
je short loc_5c75b5
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c75b5:
mov eax, dword ptr [esi + 044h]
xor ebx, ebx
cmp eax, ebx
jne short loc_5c75d0
mov ecx, dword ptr [esi + 4]
push 0150h
push ebx
push esi
call dword ptr [ecx]
add esp, 0Ch
mov dword ptr [esi + 044h], eax
loc_5c75d0:
push 1
push 032h
push offset unk_86b450
push ebx
push esi
mov dword ptr [esi + 038h], 8
call near ptr ?jpeg_add_quant_table@D3DX@@YGXPAUjpeg_compress_struct@1@HPBIHH@Z
push 1
push 032h
push offset unk_86b350
push 1
push esi
call near ptr ?jpeg_add_quant_table@D3DX@@YGXPAUjpeg_compress_struct@1@HPBIHH@Z
add esp, 028h
call near ptr ?std_huff_tables@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
lea eax, [esi + 088h]
mov ecx, 010h
mov dl, 5
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c7610:
mov byte ptr [eax - 010h], bl
mov byte ptr [eax], 1
mov byte ptr [eax + 010h], dl
inc eax
dec ecx
jne short loc_5c7610
cmp dword ptr [esi + 038h], 8
mov dword ptr [esi + 0ACh], ebx
mov dword ptr [esi + 0A8h], ebx
mov byte ptr [esi + 0B0h], bl
mov byte ptr [esi + 0B1h], bl
mov byte ptr [esi + 0B2h], bl
jle short loc_5c7648
mov byte ptr [esi + 0B2h], 1
loc_5c7648:
push esi
mov byte ptr [esi + 0B3h], bl
mov dword ptr [esi + 0B4h], ebx
mov dword ptr [esi + 0B8h], ebx
mov dword ptr [esi + 0BCh], ebx
mov dword ptr [esi + 0C0h], ebx
mov byte ptr [esi + 0C5h], 1
mov byte ptr [esi + 0C6h], 1
mov byte ptr [esi + 0C7h], bl
mov word ptr [esi + 0C8h], 1
mov word ptr [esi + 0CAh], 1
call near ptr ?jpeg_default_colorspace@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
add esp, 4
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
