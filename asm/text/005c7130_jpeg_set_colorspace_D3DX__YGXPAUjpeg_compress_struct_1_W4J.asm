.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_set_colorspace@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_COLOR_SPACE@1@@Z
public loc_5c7156
public loc_5c717b
public loc_5c71a3
public loc_5c720c
public loc_5c7272
public loc_5c72f9
public loc_5c737d
public loc_5c7391
public loc_5c73b3
public loc_5c73c0
public loc_5c73e5
public loc_5c73f6
public loc_5c73fc
.text segment byte public use32 'CODE'
?jpeg_set_colorspace@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_COLOR_SPACE@1@@Z:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
cmp dword ptr [esi + 014h], 064h
push edi
je short loc_5c7156
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c7156:
mov eax, dword ptr [esp + 014h]
cmp eax, 5
mov dword ptr [esi + 040h], eax
mov byte ptr [esi + 0C4h], 0
mov byte ptr [esi + 0CCh], 0
db 0Fh,087h,071h,02h,00h,00h ; ja 0x5c73e5
db 0FFh,024h,085h,0FCh,073h,05Ch,00h ; jmp dword ptr [eax*4 + 0x5c73fc]
loc_5c717b:
mov ebx, 1
mov byte ptr [esi + 0C4h], bl
mov dword ptr [esi + 03Ch], ebx
mov esi, dword ptr [esi + 044h]
xor eax, eax
pop edi
mov dword ptr [esi], ebx
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], eax
pop esi
pop ebx
ret
loc_5c71a3:
mov eax, dword ptr [esi + 044h]
mov dword ptr [esi + 03Ch], 3
xor ecx, ecx
mov ebx, 1
mov byte ptr [esi + 0CCh], bl
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 0Ch], ebx
mov dword ptr [eax], 052h
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov eax, dword ptr [esi + 044h]
add eax, 054h
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 0Ch], ebx
mov dword ptr [eax], 047h
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov esi, dword ptr [esi + 044h]
add esi, 0A8h
pop edi
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi], 042h
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 014h], ecx
mov dword ptr [esi + 018h], ecx
pop esi
pop ebx
ret
loc_5c720c:
mov eax, dword ptr [esi + 044h]
mov dword ptr [esi + 03Ch], 3
mov ebx, 1
mov byte ptr [esi + 0C4h], bl
mov dword ptr [eax], ebx
xor ecx, ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov edx, 2
mov dword ptr [eax + 8], edx
mov dword ptr [eax + 0Ch], edx
mov eax, dword ptr [esi + 044h]
add eax, 054h
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 0Ch], ebx
mov dword ptr [eax + 010h], ebx
mov dword ptr [eax + 014h], ebx
mov dword ptr [eax + 018h], ebx
mov dword ptr [eax], edx
mov esi, dword ptr [esi + 044h]
add esi, 0A8h
pop edi
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi], 3
pop esi
pop ebx
ret
loc_5c7272:
mov eax, dword ptr [esi + 044h]
mov dword ptr [esi + 03Ch], 4
xor ecx, ecx
mov ebx, 1
mov byte ptr [esi + 0CCh], bl
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 0Ch], ebx
mov dword ptr [eax], 043h
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov eax, dword ptr [esi + 044h]
mov dword ptr [eax + 05Ch], ebx
mov dword ptr [eax + 060h], ebx
mov dword ptr [eax + 054h], 04Dh
mov dword ptr [eax + 064h], ecx
mov dword ptr [eax + 068h], ecx
mov dword ptr [eax + 06Ch], ecx
add eax, 054h
mov eax, dword ptr [esi + 044h]
add eax, 0A8h
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 0Ch], ebx
mov dword ptr [eax], 059h
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov esi, dword ptr [esi + 044h]
add esi, 0FCh
pop edi
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi], 04Bh
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 014h], ecx
mov dword ptr [esi + 018h], ecx
pop esi
pop ebx
ret
loc_5c72f9:
mov eax, dword ptr [esi + 044h]
mov dword ptr [esi + 03Ch], 4
mov ebx, 1
mov byte ptr [esi + 0CCh], bl
mov dword ptr [eax], ebx
xor ecx, ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov edx, 2
mov dword ptr [eax + 8], edx
mov dword ptr [eax + 0Ch], edx
mov eax, dword ptr [esi + 044h]
mov dword ptr [eax + 05Ch], ebx
mov dword ptr [eax + 060h], ebx
mov dword ptr [eax + 064h], ebx
mov dword ptr [eax + 068h], ebx
mov dword ptr [eax + 06Ch], ebx
mov dword ptr [eax + 054h], edx
add eax, 054h
mov eax, dword ptr [esi + 044h]
add eax, 0A8h
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 0Ch], ebx
mov dword ptr [eax + 010h], ebx
mov dword ptr [eax + 014h], ebx
mov dword ptr [eax + 018h], ebx
mov dword ptr [eax], 3
mov esi, dword ptr [esi + 044h]
add esi, 0FCh
pop edi
mov dword ptr [esi], 4
mov dword ptr [esi + 8], edx
mov dword ptr [esi + 0Ch], edx
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 014h], ecx
mov dword ptr [esi + 018h], ecx
pop esi
pop ebx
ret
loc_5c737d:
mov eax, dword ptr [esi + 024h]
mov ebx, 1
cmp eax, ebx
mov dword ptr [esi + 03Ch], eax
jl short loc_5c7391
cmp eax, 4
jle short loc_5c73b3
loc_5c7391:
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 01Ah
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 03Ch]
mov dword ptr [edx + 018h], eax
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 01Ch], 4
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5c73b3:
mov eax, dword ptr [esi + 03Ch]
xor edi, edi
xor ecx, ecx
cmp eax, edi
jle short loc_5c73f6
xor edx, edx
loc_5c73c0:
mov eax, dword ptr [esi + 044h]
add eax, edx
mov dword ptr [eax], ecx
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 0Ch], ebx
mov dword ptr [eax + 010h], edi
mov dword ptr [eax + 014h], edi
mov dword ptr [eax + 018h], edi
mov eax, dword ptr [esi + 03Ch]
inc ecx
add edx, 054h
cmp ecx, eax
jl short loc_5c73c0
pop edi
pop esi
pop ebx
ret
loc_5c73e5:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 0Ah
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c73f6:
pop edi
pop esi
pop ebx
ret
db 08Bh,0FFh
loc_5c73fc:
dd offset loc_5c737d
db 07Bh,071h,05Ch,00h,0A3h,071h,05Ch,00h,0Ch,072h,05Ch,00h,072h,072h,05Ch,00h
db 0F9h,072h,05Ch,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
