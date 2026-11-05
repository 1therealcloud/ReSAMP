.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_alloc_huff_table@D3DX@@YGPAUJHUFF_TBL@1@PAUjpeg_common_struct@1@@Z:near
extern ?jpeg_gen_optimal_table@D3DX@@YGXPAUjpeg_compress_struct@1@PAUJHUFF_TBL@1@QAJ@Z:near
public ?finish_pass_gather@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c4fe0
public loc_5c500d
public loc_5c5027
public loc_5c5048
public loc_5c5062
public loc_5c5087
.text segment byte public use32 'CODE'
?finish_pass_gather@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
sub esp, 010h
push esi
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [esi + 015Ch]
mov ecx, dword ptr [esi + 0E4h]
mov dword ptr [esp + 4], eax
xor eax, eax
cmp ecx, eax
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 8], eax
jle near ptr loc_5c5087
push ebx
lea ecx, [esi + 0E8h]
push ebp
mov dword ptr [esp + 020h], ecx
push edi
jmp short loc_5c4fe0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c4fe0:
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [edx]
mov edi, dword ptr [eax + 014h]
mov ebp, dword ptr [eax + 018h]
mov al, byte ptr [esp + edi*1 + 018h]
test al, al
lea ebx, [esp + edi*1 + 018h]
jne short loc_5c5027
mov eax, dword ptr [esi + edi*4 + 058h]
test eax, eax
jne short loc_5c500d
push esi
call near ptr ?jpeg_alloc_huff_table@D3DX@@YGPAUJHUFF_TBL@1@PAUjpeg_common_struct@1@@Z
add esp, 4
mov dword ptr [esi + edi*4 + 058h], eax
loc_5c500d:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + edi*4 + 04Ch]
mov edx, dword ptr [esi + edi*4 + 058h]
push ecx
push edx
push esi
call near ptr ?jpeg_gen_optimal_table@D3DX@@YGXPAUjpeg_compress_struct@1@PAUJHUFF_TBL@1@QAJ@Z
add esp, 0Ch
mov byte ptr [ebx], 1
loc_5c5027:
mov al, byte ptr [esp + ebp*1 + 01Ch]
test al, al
lea edi, [esp + ebp*1 + 01Ch]
jne short loc_5c5062
mov eax, dword ptr [esi + ebp*4 + 068h]
test eax, eax
jne short loc_5c5048
push esi
call near ptr ?jpeg_alloc_huff_table@D3DX@@YGPAUJHUFF_TBL@1@PAUjpeg_common_struct@1@@Z
add esp, 4
mov dword ptr [esi + ebp*4 + 068h], eax
loc_5c5048:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + ebp*4 + 05Ch]
mov edx, dword ptr [esi + ebp*4 + 068h]
push ecx
push edx
push esi
call near ptr ?jpeg_gen_optimal_table@D3DX@@YGXPAUjpeg_compress_struct@1@PAUJHUFF_TBL@1@QAJ@Z
add esp, 0Ch
mov byte ptr [edi], 1
loc_5c5062:
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esi + 0E4h]
inc eax
add edx, 4
cmp eax, ecx
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 024h], edx
jl near ptr loc_5c4fe0
pop edi
pop ebp
pop ebx
loc_5c5087:
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
