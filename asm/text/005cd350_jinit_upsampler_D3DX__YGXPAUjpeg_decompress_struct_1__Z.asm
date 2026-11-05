.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?fullsize_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z:near
extern ?h2v1_fancy_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z:near
extern ?h2v1_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z:near
extern ?h2v2_fancy_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z:near
extern ?h2v2_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z:near
extern ?int_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z:near
extern ?jround_up@D3DX@@YGJJJ@Z:near
extern ?noop_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z:near
extern ?sep_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEPAIIPAPAE2I@Z:near
extern ?start_pass_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
public ?jinit_upsampler@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5cd39f
public loc_5cd3b4
public loc_5cd3b9
public loc_5cd3e0
public loc_5cd425
public loc_5cd43c
public loc_5cd45f
public loc_5cd467
public loc_5cd494
public loc_5cd49c
public loc_5cd4d0
public loc_5cd4e1
public loc_5cd50b
public loc_5cd526
.text segment byte public use32 'CODE'
?jinit_upsampler@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
sub esp, 010h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 020h]
mov eax, dword ptr [esi + 4]
push 04Ch
push 1
push esi
call dword ptr [eax]
mov ebx, eax
mov dword ptr [esi + 01A0h], ebx
mov dword ptr [ebx], offset ?start_pass_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov dword ptr [ebx + 4], offset ?sep_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEPAIIPAPAE2I@Z
mov byte ptr [ebx + 8], 0
mov al, byte ptr [esi + 010Ah]
add esp, 0Ch
test al, al
mov dword ptr [esp + 018h], ebx
je short loc_5cd39f
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 019h
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5cd39f:
mov al, byte ptr [esi + 048h]
test al, al
je short loc_5cd3b4
cmp dword ptr [esi + 0118h], 1
mov byte ptr [esp + 020h], 1
jg short loc_5cd3b9
loc_5cd3b4:
mov byte ptr [esp + 020h], 0
loc_5cd3b9:
mov eax, dword ptr [esi + 024h]
test eax, eax
mov ebp, dword ptr [esi + 0C4h]
mov dword ptr [esp + 0Ch], 0
jle near ptr loc_5cd526
add ebp, 024h
add ebx, 01Ch
push edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5cd3e0:
mov ecx, dword ptr [ebp]
mov eax, dword ptr [ebp - 01Ch]
mov edi, dword ptr [esi + 0118h]
imul eax, ecx
cdq
idiv edi
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [ebp - 018h]
imul eax, ecx
cdq
idiv edi
mov edx, dword ptr [esi + 0114h]
mov dword ptr [esp + 018h], edx
mov ecx, eax
mov eax, dword ptr [esi + 0110h]
mov dword ptr [ebx + 018h], ecx
cmp byte ptr [ebp + 0Ch], 0
jne short loc_5cd425
mov dword ptr [ebx], offset ?noop_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z
jmp near ptr loc_5cd50b
loc_5cd425:
mov edi, dword ptr [esp + 014h]
cmp edi, eax
jne short loc_5cd43c
cmp ecx, edx
jne short loc_5cd43c
mov dword ptr [ebx], offset ?fullsize_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z
jmp near ptr loc_5cd50b
loc_5cd43c:
add edi, edi
cmp edi, eax
jne short loc_5cd49c
cmp ecx, edx
jne short loc_5cd467
mov al, byte ptr [esp + 024h]
test al, al
je short loc_5cd45f
cmp dword ptr [ebp + 4], 2
jbe short loc_5cd45f
mov dword ptr [ebx], offset ?h2v1_fancy_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z
jmp near ptr loc_5cd4e1
loc_5cd45f:
mov dword ptr [ebx], offset ?h2v1_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z
jmp short loc_5cd4e1
loc_5cd467:
cmp edi, eax
jne short loc_5cd49c
mov edi, dword ptr [esp + 018h]
lea edx, [ecx + ecx*1]
cmp edx, edi
jne short loc_5cd49c
mov al, byte ptr [esp + 024h]
test al, al
je short loc_5cd494
cmp dword ptr [ebp + 4], 2
jbe short loc_5cd494
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ebx], offset ?h2v2_fancy_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z
mov byte ptr [eax + 8], 1
jmp short loc_5cd4e1
loc_5cd494:
mov dword ptr [ebx], offset ?h2v2_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z
jmp short loc_5cd4e1
loc_5cd49c:
cdq
idiv dword ptr [esp + 014h]
test edx, edx
mov dword ptr [esp + 014h], eax
jne short loc_5cd4d0
mov eax, dword ptr [esp + 018h]
cdq
idiv ecx
test edx, edx
jne short loc_5cd4d0
mov edi, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 01Ch]
mov dl, byte ptr [esp + 014h]
mov dword ptr [ebx], offset ?int_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z
mov byte ptr [edi + ecx*1 + 044h], dl
mov byte ptr [edi + ecx*1 + 048h], al
jmp short loc_5cd4e1
loc_5cd4d0:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 026h
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5cd4e1:
mov edx, dword ptr [esi + 0114h]
mov eax, dword ptr [esi + 0110h]
mov ecx, dword ptr [esi + 05Ch]
mov edi, dword ptr [esi + 4]
push edx
push eax
push ecx
call near ptr ?jround_up@D3DX@@YGJJJ@Z
add esp, 8
push eax
push 1
push esi
call dword ptr [edi + 8]
add esp, 010h
mov dword ptr [ebx - 010h], eax
loc_5cd50b:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esi + 024h]
inc eax
add ebx, 4
add ebp, 054h
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_5cd3e0
pop edi
loc_5cd526:
pop esi
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
