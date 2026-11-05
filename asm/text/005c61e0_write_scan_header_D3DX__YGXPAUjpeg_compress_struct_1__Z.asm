.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
extern ?emit_dht@D3DX@@YGXPAUjpeg_compress_struct@1@HH@Z:near
extern ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z:near
extern ?emit_sos@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
public ?write_scan_header@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c6212
public loc_5c6244
public loc_5c6256
public loc_5c6273
public loc_5c6285
public loc_5c6286
public loc_5c62bc
.text segment byte public use32 'CODE'
?write_scan_header@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov al, byte ptr [esi + 0B1h]
test al, al
push edi
mov edi, dword ptr [esi + 014Ch]
mov dword ptr [esp + 010h], edi
jne near ptr loc_5c6286
mov eax, dword ptr [esi + 0E4h]
push ebp
xor ebp, ebp
test eax, eax
jle short loc_5c6285
lea ebx, [esi + 0E8h]
loc_5c6212:
mov al, byte ptr [esi + 0D4h]
test al, al
mov edi, dword ptr [ebx]
je short loc_5c6256
mov eax, dword ptr [esi + 012Ch]
test eax, eax
jne short loc_5c6244
mov eax, dword ptr [esi + 0134h]
test eax, eax
jne short loc_5c6273
mov eax, dword ptr [edi + 014h]
push eax
xor al, al
mov ecx, esi
call near ptr ?emit_dht@D3DX@@YGXPAUjpeg_compress_struct@1@HH@Z
add esp, 4
jmp short loc_5c6273
loc_5c6244:
mov ecx, dword ptr [edi + 018h]
push ecx
mov al, 1
mov ecx, esi
call near ptr ?emit_dht@D3DX@@YGXPAUjpeg_compress_struct@1@HH@Z
add esp, 4
jmp short loc_5c6273
loc_5c6256:
mov edx, dword ptr [edi + 014h]
push edx
xor al, al
mov ecx, esi
call near ptr ?emit_dht@D3DX@@YGXPAUjpeg_compress_struct@1@HH@Z
mov eax, dword ptr [edi + 018h]
push eax
mov al, 1
mov ecx, esi
call near ptr ?emit_dht@D3DX@@YGXPAUjpeg_compress_struct@1@HH@Z
add esp, 8
loc_5c6273:
mov eax, dword ptr [esi + 0E4h]
inc ebp
add ebx, 4
cmp ebp, eax
jl short loc_5c6212
mov edi, dword ptr [esp + 014h]
loc_5c6285:
pop ebp
loc_5c6286:
mov ecx, dword ptr [esi + 0BCh]
cmp ecx, dword ptr [edi + 01Ch]
je short loc_5c62bc
push 0DDh
call near ptr ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z
add esp, 4
mov ebx, 4
call near ptr ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
mov ebx, dword ptr [esi + 0BCh]
call near ptr ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
mov edx, dword ptr [esi + 0BCh]
mov dword ptr [edi + 01Ch], edx
loc_5c62bc:
pop edi
mov eax, esi
pop esi
pop ebx
jmp near ptr ?emit_sos@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
