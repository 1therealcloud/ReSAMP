.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_alloc_quant_table@D3DX@@YGPAUJQUANT_TBL@1@PAUjpeg_common_struct@1@@Z:near
extern ?jpeg_set_colorspace@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_COLOR_SPACE@1@@Z:near
extern ?jpeg_set_defaults@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
public ?jpeg_copy_critical_parameters@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_compress_struct@1@@Z
public loc_5c7f2b
public loc_5c7f86
public loc_5c7f9b
public loc_5c7fb7
public loc_5c7fdc
public loc_5c8002
public loc_5c8026
public loc_5c8050
public loc_5c806d
public loc_5c8090
public loc_5c80b6
public loc_5c80cc
public loc_5c80ee
public loc_5c8116
public loc_5c813e
.text segment byte public use32 'CODE'
?jpeg_copy_critical_parameters@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_compress_struct@1@@Z:
sub esp, 0Ch
push ebp
mov ebp, dword ptr [esp + 018h]
cmp dword ptr [ebp + 014h], 064h
push edi
je short loc_5c7f2b
mov eax, dword ptr [ebp]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [ebp]
mov edx, dword ptr [ebp + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [ebp]
push ebp
call dword ptr [eax]
add esp, 4
loc_5c7f2b:
mov edi, dword ptr [esp + 018h]
mov ecx, dword ptr [edi + 01Ch]
mov dword ptr [ebp + 01Ch], ecx
mov edx, dword ptr [edi + 020h]
mov dword ptr [ebp + 020h], edx
mov eax, dword ptr [edi + 024h]
push ebx
mov dword ptr [ebp + 024h], eax
mov ecx, dword ptr [edi + 028h]
push esi
push ebp
mov dword ptr [ebp + 028h], ecx
call near ptr ?jpeg_set_defaults@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov edx, dword ptr [edi + 028h]
push edx
push ebp
call near ptr ?jpeg_set_colorspace@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_COLOR_SPACE@1@@Z
mov eax, dword ptr [edi + 0C0h]
mov dword ptr [ebp + 038h], eax
mov cl, byte ptr [edi + 010Ah]
lea esi, [edi + 090h]
add esp, 0Ch
mov byte ptr [ebp + 0B3h], cl
mov dword ptr [esp + 024h], esi
lea ebx, [ebp + 048h]
mov dword ptr [esp + 010h], 4
loc_5c7f86:
cmp dword ptr [esi], 0
je short loc_5c7fb7
cmp dword ptr [ebx], 0
jne short loc_5c7f9b
push ebp
call near ptr ?jpeg_alloc_quant_table@D3DX@@YGPAUJQUANT_TBL@1@PAUjpeg_common_struct@1@@Z
add esp, 4
mov dword ptr [ebx], eax
loc_5c7f9b:
mov esi, dword ptr [esi]
mov edi, dword ptr [ebx]
mov ecx, 020h
rep movsd
mov edx, dword ptr [ebx]
mov edi, dword ptr [esp + 020h]
mov esi, dword ptr [esp + 024h]
mov byte ptr [edx + 080h], 0
loc_5c7fb7:
mov eax, dword ptr [esp + 010h]
add esi, 4
add ebx, 4
dec eax
mov dword ptr [esp + 024h], esi
mov dword ptr [esp + 010h], eax
jne short loc_5c7f86
mov eax, dword ptr [edi + 024h]
cmp eax, 1
mov dword ptr [ebp + 03Ch], eax
jl short loc_5c7fdc
cmp eax, 4
jle short loc_5c8002
loc_5c7fdc:
mov eax, dword ptr [ebp]
mov dword ptr [eax + 014h], 01Ah
mov ecx, dword ptr [ebp]
mov edx, dword ptr [ebp + 03Ch]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [ebp]
mov dword ptr [eax + 01Ch], 4
mov ecx, dword ptr [ebp]
push ebp
call dword ptr [ecx]
add esp, 4
loc_5c8002:
mov eax, dword ptr [ebp + 03Ch]
test eax, eax
mov ebx, dword ptr [edi + 0C4h]
mov edx, dword ptr [ebp + 044h]
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 020h], edx
jle near ptr loc_5c80ee
loc_5c8026:
mov eax, dword ptr [ebx]
mov dword ptr [edx], eax
mov ecx, dword ptr [ebx + 8]
mov dword ptr [edx + 8], ecx
mov eax, dword ptr [ebx + 0Ch]
mov dword ptr [edx + 0Ch], eax
mov esi, dword ptr [ebx + 010h]
test esi, esi
mov dword ptr [edx + 010h], esi
jl short loc_5c8050
cmp esi, 4
jge short loc_5c8050
mov eax, dword ptr [edi + esi*4 + 090h]
test eax, eax
jne short loc_5c806d
loc_5c8050:
mov ecx, dword ptr [ebp]
mov dword ptr [ecx + 014h], 034h
mov edx, dword ptr [ebp]
mov dword ptr [edx + 018h], esi
mov eax, dword ptr [ebp]
push ebp
call dword ptr [eax]
mov edx, dword ptr [esp + 024h]
add esp, 4
loc_5c806d:
mov ecx, dword ptr [ebx + 04Ch]
test ecx, ecx
mov eax, dword ptr [edi + esi*4 + 090h]
je short loc_5c80cc
sub ecx, eax
mov ebx, eax
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 024h], 040h
jmp short loc_5c8090
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c8090:
mov dx, word ptr [ecx + ebx*1]
cmp dx, word ptr [ebx]
je short loc_5c80b6
mov eax, dword ptr [ebp]
mov dword ptr [eax + 014h], 02Ch
mov ecx, dword ptr [ebp]
mov dword ptr [ecx + 018h], esi
mov edx, dword ptr [ebp]
push ebp
call dword ptr [edx]
mov ecx, dword ptr [esp + 01Ch]
add esp, 4
loc_5c80b6:
mov eax, dword ptr [esp + 024h]
add ebx, 2
dec eax
mov dword ptr [esp + 024h], eax
jne short loc_5c8090
mov ebx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 020h]
loc_5c80cc:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [ebp + 03Ch]
inc eax
add ebx, 054h
add edx, 054h
cmp eax, ecx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 020h], edx
jl near ptr loc_5c8026
loc_5c80ee:
mov al, byte ptr [edi + 0100h]
test al, al
pop esi
pop ebx
je short loc_5c813e
cmp byte ptr [edi + 0101h], 1
jne short loc_5c8116
mov byte ptr [ebp + 0C5h], 1
mov al, byte ptr [edi + 0102h]
mov byte ptr [ebp + 0C6h], al
loc_5c8116:
mov cl, byte ptr [edi + 0103h]
mov byte ptr [ebp + 0C7h], cl
mov dx, word ptr [edi + 0104h]
mov word ptr [ebp + 0C8h], dx
mov ax, word ptr [edi + 0106h]
mov word ptr [ebp + 0CAh], ax
loc_5c813e:
pop edi
pop ebp
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
