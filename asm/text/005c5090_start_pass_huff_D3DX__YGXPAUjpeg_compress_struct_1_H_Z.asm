.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?encode_mcu_gather@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAY0EA@F@Z:near
extern ?encode_mcu_huff@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAY0EA@F@Z:near
extern ?finish_pass_gather@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?finish_pass_huff@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?jpeg_make_c_derived_tbl@D3DX@@YGXPAUjpeg_compress_struct@1@HHPAPAUc_derived_tbl@1@@Z:near
public ?start_pass_huff@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
public loc_5c50b7
public loc_5c50c5
public loc_5c50f0
public loc_5c5111
public loc_5c5127
public loc_5c5130
public loc_5c5146
public loc_5c5162
public loc_5c518b
public loc_5c519a
public loc_5c51b9
public loc_5c51ec
.text segment byte public use32 'CODE'
?start_pass_huff@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:
mov al, byte ptr [esp + 8]
sub esp, 8
test al, al
push ebp
push esi
mov esi, dword ptr [esp + 014h]
mov ebp, dword ptr [esi + 015Ch]
je short loc_5c50b7
mov dword ptr [ebp + 4], offset ?encode_mcu_gather@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAY0EA@F@Z
mov dword ptr [ebp + 8], offset ?finish_pass_gather@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
jmp short loc_5c50c5
loc_5c50b7:
mov dword ptr [ebp + 4], offset ?encode_mcu_huff@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAY0EA@F@Z
mov dword ptr [ebp + 8], offset ?finish_pass_huff@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
loc_5c50c5:
mov eax, dword ptr [esi + 0E4h]
xor edx, edx
cmp eax, edx
mov dword ptr [esp + 8], edx
jle near ptr loc_5c51ec
lea eax, [ebp + 014h]
lea ecx, [esi + 0E8h]
push ebx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 018h], ecx
push edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5c50f0:
mov eax, dword ptr [esp + 01Ch]
mov eax, dword ptr [eax]
mov edi, dword ptr [eax + 014h]
mov ebx, dword ptr [eax + 018h]
mov al, byte ptr [esp + 020h]
test al, al
je near ptr loc_5c519a
cmp edi, edx
jl short loc_5c5111
cmp edi, 4
jl short loc_5c5127
loc_5c5111:
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 032h
mov edx, dword ptr [esi]
mov dword ptr [edx + 018h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5127:
test ebx, ebx
jl short loc_5c5130
cmp ebx, 4
jl short loc_5c5146
loc_5c5130:
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 032h
mov edx, dword ptr [esi]
mov dword ptr [edx + 018h], ebx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5146:
mov eax, dword ptr [ebp + edi*4 + 04Ch]
test eax, eax
jne short loc_5c5162
mov ecx, dword ptr [esi + 4]
push 0404h
push 1
push esi
call dword ptr [ecx]
add esp, 0Ch
mov dword ptr [ebp + edi*4 + 04Ch], eax
loc_5c5162:
mov edi, dword ptr [ebp + edi*4 + 04Ch]
xor eax, eax
mov ecx, 0101h
rep stosd
mov eax, dword ptr [ebp + ebx*4 + 05Ch]
test eax, eax
jne short loc_5c518b
mov edx, dword ptr [esi + 4]
push 0404h
push 1
push esi
call dword ptr [edx]
add esp, 0Ch
mov dword ptr [ebp + ebx*4 + 05Ch], eax
loc_5c518b:
mov edi, dword ptr [ebp + ebx*4 + 05Ch]
mov ecx, 0101h
xor eax, eax
rep stosd
jmp short loc_5c51b9
loc_5c519a:
lea eax, [ebp + edi*4 + 02Ch]
push eax
push edi
push 1
push esi
call near ptr ?jpeg_make_c_derived_tbl@D3DX@@YGXPAUjpeg_compress_struct@1@HHPAPAUc_derived_tbl@1@@Z
lea ecx, [ebp + ebx*4 + 03Ch]
push ecx
push ebx
push 0
push esi
call near ptr ?jpeg_make_c_derived_tbl@D3DX@@YGXPAUjpeg_compress_struct@1@HHPAPAUc_derived_tbl@1@@Z
add esp, 020h
loc_5c51b9:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 01Ch]
xor edx, edx
mov dword ptr [ecx], edx
add ecx, 4
inc eax
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esi + 0E4h]
add ebx, 4
cmp eax, ecx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 01Ch], ebx
jl near ptr loc_5c50f0
pop edi
pop ebx
loc_5c51ec:
mov dword ptr [ebp + 0Ch], edx
mov dword ptr [ebp + 010h], edx
mov eax, dword ptr [esi + 0BCh]
pop esi
mov dword ptr [ebp + 024h], eax
mov dword ptr [ebp + 028h], edx
pop ebp
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
