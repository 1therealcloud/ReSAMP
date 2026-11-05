.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_alloc_huff_table@D3DX@@YGPAUJHUFF_TBL@1@PAUjpeg_common_struct@1@@Z:near
public ?add_huff_table@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAUJHUFF_TBL@1@PBE2@Z
public loc_5c7029
public loc_5c7053
public loc_5c7096
public loc_5c70a9
.text segment byte public use32 'CODE'
?add_huff_table@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAUJHUFF_TBL@1@PBE2@Z:
push ebp
mov ebp, dword ptr [esp + 8]
push esi
push edi
mov edi, eax
cmp dword ptr [ebx], 0
jne short loc_5c7029
push ebp
call near ptr ?jpeg_alloc_huff_table@D3DX@@YGPAUJHUFF_TBL@1@PAUjpeg_common_struct@1@@Z
add esp, 4
mov dword ptr [ebx], eax
loc_5c7029:
mov ecx, dword ptr [ebx]
mov eax, edi
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 0Ch], edx
mov al, byte ptr [eax + 010h]
mov byte ptr [ecx + 010h], al
xor esi, esi
lea eax, [edi + 7]
mov ecx, 2
loc_5c7053:
movzx edi, byte ptr [eax - 5]
movzx edx, byte ptr [eax - 6]
add edx, edi
movzx edi, byte ptr [eax - 4]
add edx, edi
movzx edi, byte ptr [eax - 3]
add edx, edi
movzx edi, byte ptr [eax - 2]
add edx, edi
movzx edi, byte ptr [eax - 1]
add edx, edi
movzx edi, byte ptr [eax + 1]
add edx, edi
movzx edi, byte ptr [eax]
add edi, esi
add eax, 8
dec ecx
lea esi, [edi + edx*1]
jne short loc_5c7053
cmp esi, 1
jl short loc_5c7096
cmp esi, 0100h
jle short loc_5c70a9
loc_5c7096:
mov eax, dword ptr [ebp]
mov dword ptr [eax + 014h], 8
mov ecx, dword ptr [ebp]
push ebp
call dword ptr [ecx]
add esp, 4
loc_5c70a9:
mov edi, dword ptr [ebx]
mov ecx, esi
mov esi, dword ptr [esp + 014h]
mov edx, ecx
shr ecx, 2
add edi, 011h
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov eax, dword ptr [ebx]
pop edi
pop esi
mov byte ptr [eax + 0111h], 0
pop ebp
ret
db 090h
.text ends
end
