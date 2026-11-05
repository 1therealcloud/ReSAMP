.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?emit_dqt@D3DX@@YGHPAUjpeg_compress_struct@1@H@Z:near
extern ?emit_sof@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z:near
public ?write_frame_header@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c6120
public loc_5c613a
public loc_5c6168
public loc_5c6171
public loc_5c6173
public loc_5c6179
public loc_5c6199
public loc_5c619b
public loc_5c61b5
public loc_5c61cc
public loc_5c61db
.text segment byte public use32 'CODE'
?write_frame_header@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 03Ch]
mov ebx, dword ptr [esi + 044h]
push edi
xor ebp, ebp
xor edi, edi
test eax, eax
jle short loc_5c613a
add ebx, 010h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c6120:
mov eax, dword ptr [ebx]
push eax
mov eax, esi
call near ptr ?emit_dqt@D3DX@@YGHPAUjpeg_compress_struct@1@H@Z
add ebp, eax
mov eax, dword ptr [esi + 03Ch]
add esp, 4
inc edi
add ebx, 054h
cmp edi, eax
jl short loc_5c6120
loc_5c613a:
mov al, byte ptr [esi + 0B1h]
test al, al
jne short loc_5c6199
mov al, byte ptr [esi + 0D4h]
test al, al
jne short loc_5c6199
cmp dword ptr [esi + 038h], 8
jne short loc_5c6199
mov ecx, dword ptr [esi + 03Ch]
test ecx, ecx
mov eax, dword ptr [esi + 044h]
mov edx, 1
mov bl, dl
jle short loc_5c6179
add eax, 018h
loc_5c6168:
cmp dword ptr [eax - 4], edx
jg short loc_5c6171
cmp dword ptr [eax], edx
jle short loc_5c6173
loc_5c6171:
xor bl, bl
loc_5c6173:
add eax, 054h
dec ecx
jne short loc_5c6168
loc_5c6179:
test ebp, ebp
je short loc_5c619b
test bl, bl
je short loc_5c619b
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 04Bh
mov edx, dword ptr [esi]
push 0
push esi
xor bl, bl
call dword ptr [edx + 4]
add esp, 8
jmp short loc_5c619b
loc_5c6199:
xor bl, bl
loc_5c619b:
mov al, byte ptr [esi + 0B1h]
test al, al
pop edi
mov ecx, esi
je short loc_5c61b5
pop esi
pop ebp
mov eax, 0C9h
pop ebx
jmp near ptr ?emit_sof@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z
loc_5c61b5:
mov al, byte ptr [esi + 0D4h]
test al, al
pop esi
pop ebp
je short loc_5c61cc
mov eax, 0C2h
pop ebx
jmp near ptr ?emit_sof@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z
loc_5c61cc:
test bl, bl
pop ebx
mov eax, 0C0h
jne short loc_5c61db
mov eax, 0C1h
loc_5c61db:
jmp near ptr ?emit_sof@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z
.text ends
end
