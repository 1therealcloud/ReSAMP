.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?ycc_rgb_convert_mmx@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z
public loc_5c9010
public loc_5c905a
public loc_5c9062
public loc_5c90be
public loc_5c90cc
.text segment byte public use32 'CODE'
?ycc_rgb_convert_mmx@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z:
sub esp, 024h
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [ecx + 05Ch]
mov eax, dword ptr [ecx + 01A4h]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov edx, dword ptr [ecx + 0120h]
mov ecx, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [eax + 0Ch]
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [eax + 010h]
mov eax, dword ptr [eax + 014h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 038h]
dec eax
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 014h], ecx
js near ptr loc_5c90cc
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 038h]
push edi
mov edi, dword ptr [esp + 040h]
shl edi, 2
inc eax
mov dword ptr [esp + 048h], eax
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c9010:
mov ecx, dword ptr [esi]
mov ebx, dword ptr [edi + ecx*1]
mov ecx, dword ptr [esi + 8]
mov ecx, dword ptr [edi + ecx*1]
mov ebp, dword ptr [esp + 044h]
mov eax, dword ptr [esi + 4]
mov eax, dword ptr [edi + eax*1]
mov dword ptr [esp + 038h], ecx
mov ecx, dword ptr [ebp]
add ebp, 4
mov dword ptr [esp + 044h], ebp
mov ebp, dword ptr [esp + 010h]
add edi, 4
test ebp, ebp
mov dword ptr [esp + 030h], edi
jbe short loc_5c90be
mov esi, ebx
mov ebx, dword ptr [esp + 038h]
sub esi, eax
sub ebx, eax
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 018h], ebx
mov dword ptr [esp + 038h], ebp
jmp short loc_5c9062
loc_5c905a:
mov esi, dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 018h]
loc_5c9062:
movzx ebp, byte ptr [ebx + eax*1]
movzx esi, byte ptr [esi + eax*1]
mov ebx, dword ptr [esp + 01Ch]
mov ebx, dword ptr [ebx + ebp*4]
movzx edi, byte ptr [eax]
add ebx, esi
mov dl, byte ptr [ebx + edx*1]
mov byte ptr [ecx], dl
mov edx, dword ptr [esp + 020h]
mov ebx, dword ptr [edx + edi*4]
mov edx, dword ptr [esp + 024h]
add ebx, dword ptr [edx + ebp*4]
mov edx, dword ptr [esp + 028h]
sar ebx, 010h
add ebx, esi
mov bl, byte ptr [ebx + edx*1]
mov byte ptr [ecx + 1], bl
mov ebx, dword ptr [esp + 02Ch]
mov edi, dword ptr [ebx + edi*4]
add edi, esi
mov bl, byte ptr [edi + edx*1]
mov esi, dword ptr [esp + 038h]
mov byte ptr [ecx + 2], bl
add ecx, 4
inc eax
dec esi
mov dword ptr [esp + 038h], esi
jne short loc_5c905a
mov esi, dword ptr [esp + 03Ch]
mov edi, dword ptr [esp + 030h]
loc_5c90be:
dec dword ptr [esp + 048h]
jne near ptr loc_5c9010
pop edi
pop esi
pop ebp
pop ebx
loc_5c90cc:
add esp, 024h
ret
.text ends
end
