.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_calc_output_dimensions@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5cc8e7
public loc_5cc90c
public loc_5cc911
public loc_5cc91a
public loc_5cc91f
public loc_5cc925
public loc_5cc934
public loc_5cc93c
.text segment byte public use32 'CODE'
?jpeg_calc_output_dimensions@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
cmp dword ptr [esi + 014h], 0CAh
je short loc_5cc8e7
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5cc8e7:
mov ecx, dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 02Ch]
mov edx, dword ptr [esi + 020h]
mov dword ptr [esi + 05Ch], ecx
dec eax
mov ecx, 4
cmp eax, ecx
mov dword ptr [esi + 060h], edx
mov edx, 1
db 077h,01Ah ; ja 0x5cc91f
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5cc93c]
dd offset loc_5cc93c
loc_5cc90c:
mov dword ptr [esi + 064h], edx
jmp short loc_5cc925
loc_5cc911:
mov dword ptr [esi + 064h], 3
jmp short loc_5cc925
loc_5cc91a:
mov dword ptr [esi + 064h], ecx
jmp short loc_5cc925
loc_5cc91f:
mov eax, dword ptr [esi + 024h]
mov dword ptr [esi + 064h], eax
loc_5cc925:
mov al, byte ptr [esi + 04Ah]
test al, al
mov dword ptr [esi + 06Ch], edx
mov eax, edx
jne short loc_5cc934
mov eax, dword ptr [esi + 064h]
loc_5cc934:
mov dword ptr [esi + 068h], eax
pop esi
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5cc93c:
dd offset loc_5cc90c
dd offset loc_5cc91a
dd offset loc_5cc911
dd offset loc_5cc91a
dd offset loc_5cc91a
.text ends
end
