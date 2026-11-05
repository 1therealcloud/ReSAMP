.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?ycck_rgb_convert@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z
public loc_5c9240
public loc_5c92a2
public loc_5c92b0
public loc_5c9326
public loc_5c9334
.text segment byte public use32 'CODE'
?ycck_rgb_convert@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z:
sub esp, 028h
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [ecx + 05Ch]
mov eax, dword ptr [ecx + 01A4h]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov edx, dword ptr [ecx + 0120h]
mov ecx, dword ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [eax + 0Ch]
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr [eax + 010h]
mov eax, dword ptr [eax + 014h]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 03Ch]
dec eax
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 018h], ecx
js near ptr loc_5c9334
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 040h]
shl esi, 2
inc eax
push edi
mov edi, dword ptr [esp + 040h]
mov dword ptr [esp + 04Ch], eax
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c9240:
mov ecx, dword ptr [edi]
mov ebx, dword ptr [esi + ecx*1]
mov ecx, dword ptr [edi + 8]
mov ecx, dword ptr [esi + ecx*1]
mov ebp, dword ptr [esp + 048h]
mov eax, dword ptr [edi + 4]
mov eax, dword ptr [esi + eax*1]
mov dword ptr [esp + 03Ch], ecx
mov ecx, dword ptr [edi + 0Ch]
mov ecx, dword ptr [esi + ecx*1]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [ebp]
add ebp, 4
mov dword ptr [esp + 048h], ebp
mov ebp, dword ptr [esp + 010h]
add esi, 4
test ebp, ebp
mov dword ptr [esp + 034h], esi
jbe near ptr loc_5c9326
mov edi, dword ptr [esp + 014h]
mov esi, ebx
mov ebx, dword ptr [esp + 03Ch]
sub esi, eax
sub ebx, eax
sub edi, eax
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 014h], edi
mov dword ptr [esp + 03Ch], ebp
jmp short loc_5c92b0
loc_5c92a2:
mov esi, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 01Ch]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c92b0:
movzx ebp, byte ptr [ebx + eax*1]
movzx esi, byte ptr [esi + eax*1]
mov ebx, dword ptr [esp + 020h]
sub edx, dword ptr [ebx + ebp*4]
movzx edi, byte ptr [eax]
sub edx, esi
mov dl, byte ptr [edx + 0FFh]
mov byte ptr [ecx], dl
mov edx, dword ptr [esp + 024h]
mov ebx, dword ptr [edx + edi*4]
mov edx, dword ptr [esp + 028h]
add ebx, dword ptr [edx + ebp*4]
mov edx, dword ptr [esp + 02Ch]
sar ebx, 010h
mov ebp, edx
sub ebp, ebx
sub ebp, esi
mov bl, byte ptr [ebp + 0FFh]
mov ebp, dword ptr [esp + 030h]
mov byte ptr [ecx + 1], bl
mov ebx, edx
sub ebx, dword ptr [ebp + edi*4]
add ecx, 4
sub ebx, esi
mov bl, byte ptr [ebx + 0FFh]
mov esi, dword ptr [esp + 014h]
mov byte ptr [ecx - 2], bl
mov bl, byte ptr [esi + eax*1]
mov esi, dword ptr [esp + 03Ch]
mov byte ptr [ecx - 1], bl
inc eax
dec esi
mov dword ptr [esp + 03Ch], esi
jne short loc_5c92a2
mov edi, dword ptr [esp + 040h]
mov esi, dword ptr [esp + 034h]
loc_5c9326:
dec dword ptr [esp + 04Ch]
jne near ptr loc_5c9240
pop edi
pop esi
pop ebp
pop ebx
loc_5c9334:
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
