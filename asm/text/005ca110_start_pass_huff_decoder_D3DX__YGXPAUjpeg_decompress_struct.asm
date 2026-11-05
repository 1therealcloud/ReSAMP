.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_make_d_derived_tbl@D3DX@@YGXPAUjpeg_decompress_struct@1@HHPAPAUd_derived_tbl@1@@Z:near
public ?start_pass_huff_decoder@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5ca146
public loc_5ca15a
public loc_5ca180
public loc_5ca1ce
public loc_5ca1f2
public loc_5ca225
public loc_5ca22c
public loc_5ca243
.text segment byte public use32 'CODE'
?start_pass_huff_decoder@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
push ecx
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [esi + 016Ch]
test eax, eax
push edi
mov edi, dword ptr [esi + 0198h]
jne short loc_5ca146
cmp dword ptr [esi + 0170h], 03Fh
jne short loc_5ca146
mov eax, dword ptr [esi + 0174h]
test eax, eax
jne short loc_5ca146
mov eax, dword ptr [esi + 0178h]
test eax, eax
je short loc_5ca15a
loc_5ca146:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 07Ah
mov ecx, dword ptr [esi]
push -1
push esi
call dword ptr [ecx + 4]
add esp, 8
loc_5ca15a:
mov eax, dword ptr [esi + 0124h]
test eax, eax
mov dword ptr [esp + 018h], 0
jle short loc_5ca1ce
lea edx, [edi + 014h]
mov dword ptr [esp + 010h], edx
lea ebx, [esi + 0128h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5ca180:
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax + 014h]
mov ebp, dword ptr [eax + 018h]
lea eax, [edi + ecx*4 + 028h]
push eax
push ecx
push 1
push esi
call near ptr ?jpeg_make_d_derived_tbl@D3DX@@YGXPAUjpeg_decompress_struct@1@HHPAPAUd_derived_tbl@1@@Z
lea ecx, [edi + ebp*4 + 038h]
push ecx
push ebp
push 0
push esi
call near ptr ?jpeg_make_d_derived_tbl@D3DX@@YGXPAUjpeg_decompress_struct@1@HHPAPAUd_derived_tbl@1@@Z
mov ecx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 038h]
mov dword ptr [ecx], 0
add ecx, 4
add esp, 020h
inc eax
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [esi + 0124h]
add ebx, 4
cmp eax, ecx
mov dword ptr [esp + 018h], eax
jl short loc_5ca180
loc_5ca1ce:
mov eax, dword ptr [esi + 0140h]
test eax, eax
jle short loc_5ca243
mov eax, 0FFFFFF68h
sub eax, edi
lea ecx, [edi + 098h]
lea edx, [edi + 070h]
lea ebp, [esi + 0144h]
mov dword ptr [esp + 018h], eax
loc_5ca1f2:
mov eax, dword ptr [ebp]
mov eax, dword ptr [esi + eax*4 + 0128h]
mov ebx, dword ptr [eax + 014h]
mov ebx, dword ptr [edi + ebx*4 + 028h]
mov dword ptr [edx - 028h], ebx
mov ebx, dword ptr [eax + 018h]
mov ebx, dword ptr [edi + ebx*4 + 038h]
mov dword ptr [edx], ebx
mov bl, byte ptr [eax + 030h]
test bl, bl
je short loc_5ca225
mov byte ptr [ecx], 1
cmp dword ptr [eax + 024h], 1
setg al
mov byte ptr [ecx + 0Ah], al
jmp short loc_5ca22c
loc_5ca225:
mov byte ptr [ecx + 0Ah], 0
mov byte ptr [ecx], 0
loc_5ca22c:
mov eax, dword ptr [esp + 018h]
mov ebx, dword ptr [esi + 0140h]
add ebp, 4
add edx, 4
inc ecx
add eax, ecx
cmp eax, ebx
jl short loc_5ca1f2
loc_5ca243:
xor eax, eax
mov dword ptr [edi + 010h], eax
mov dword ptr [edi + 0Ch], eax
mov byte ptr [edi + 8], al
mov ecx, dword ptr [esi + 0FCh]
mov dword ptr [edi + 024h], ecx
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h
.text ends
end
