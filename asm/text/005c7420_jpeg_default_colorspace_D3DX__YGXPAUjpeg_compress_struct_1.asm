.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_set_colorspace@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_COLOR_SPACE@1@@Z:near
public ?jpeg_default_colorspace@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c7438
public loc_5c7457
public loc_5c7486
public loc_5c7493
public loc_5c74a0
public loc_5c74bf
public loc_5c7550
public loc_5c755d
public loc_5c7570
.text segment byte public use32 'CODE'
?jpeg_default_colorspace@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 028h]
cmp eax, 5
db 0Fh,087h,02Ch,01h,00h,00h ; ja 0x5c755d
db 0FFh,024h,085h,070h,075h,05Ch,00h ; jmp dword ptr [eax*4 + 0x5c7570]
loc_5c7438:
cmp dword ptr [esi + 014h], 064h
je short loc_5c7457
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c7457:
mov ecx, 1
mov dword ptr [esi + 040h], ecx
mov byte ptr [esi + 0C4h], cl
mov dword ptr [esi + 03Ch], ecx
xor edx, edx
mov byte ptr [esi + 0CCh], dl
mov esi, dword ptr [esi + 044h]
mov dword ptr [esi], ecx
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 010h], edx
mov dword ptr [esi + 014h], edx
mov dword ptr [esi + 018h], edx
pop esi
ret
loc_5c7486:
push 3
push esi
call near ptr ?jpeg_set_colorspace@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_COLOR_SPACE@1@@Z
add esp, 8
pop esi
ret
loc_5c7493:
push 4
push esi
call near ptr ?jpeg_set_colorspace@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_COLOR_SPACE@1@@Z
add esp, 8
pop esi
ret
loc_5c74a0:
cmp dword ptr [esi + 014h], 064h
je short loc_5c74bf
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 014h
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 014h]
mov dword ptr [edx + 018h], eax
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c74bf:
mov eax, dword ptr [esi + 044h]
mov dword ptr [esi + 040h], 5
mov dword ptr [esi + 03Ch], 4
mov ecx, 1
mov byte ptr [esi + 0CCh], cl
xor edx, edx
mov byte ptr [esi + 0C4h], dl
mov dword ptr [eax], ecx
mov dword ptr [eax + 010h], edx
mov dword ptr [eax + 014h], edx
mov dword ptr [eax + 018h], edx
push edi
mov edi, 2
mov dword ptr [eax + 8], edi
mov dword ptr [eax + 0Ch], edi
mov eax, dword ptr [esi + 044h]
mov dword ptr [eax + 054h], edi
mov dword ptr [eax + 05Ch], ecx
mov dword ptr [eax + 060h], ecx
mov dword ptr [eax + 064h], ecx
mov dword ptr [eax + 068h], ecx
mov dword ptr [eax + 06Ch], ecx
add eax, 054h
mov eax, dword ptr [esi + 044h]
add eax, 0A8h
mov dword ptr [eax], 3
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov esi, dword ptr [esi + 044h]
add esi, 0FCh
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 0Ch], edi
pop edi
mov dword ptr [esi], 4
mov dword ptr [esi + 010h], edx
mov dword ptr [esi + 014h], edx
mov dword ptr [esi + 018h], edx
pop esi
ret
loc_5c7550:
push 0
push esi
call near ptr ?jpeg_set_colorspace@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_COLOR_SPACE@1@@Z
add esp, 8
pop esi
ret
loc_5c755d:
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 9
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
pop esi
ret
loc_5c7570:
dd offset loc_5c7550
db 038h,074h,05Ch,00h,086h,074h,05Ch,00h,086h,074h,05Ch,00h,093h,074h,05Ch,00h
db 0A0h,074h,05Ch,00h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
