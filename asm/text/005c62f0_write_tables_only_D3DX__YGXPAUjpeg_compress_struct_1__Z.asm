.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?emit_dht@D3DX@@YGXPAUjpeg_compress_struct@1@HH@Z:near
extern ?emit_dqt@D3DX@@YGHPAUjpeg_compress_struct@1@H@Z:near
extern ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z:near
public ?write_tables_only@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c6310
public loc_5c6320
public loc_5c6338
public loc_5c634c
public loc_5c635e
public loc_5c6367
public loc_5c639a
public loc_5c63c8
.text segment byte public use32 'CODE'
?write_tables_only@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
push 0D8h
call near ptr ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z
add esp, 4
xor edi, edi
lea ebx, [esi + 048h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c6310:
cmp dword ptr [ebx], 0
je short loc_5c6320
push edi
mov eax, esi
call near ptr ?emit_dqt@D3DX@@YGHPAUjpeg_compress_struct@1@H@Z
add esp, 4
loc_5c6320:
inc edi
add ebx, 4
cmp edi, 4
jl short loc_5c6310
mov al, byte ptr [esi + 0B1h]
test al, al
jne short loc_5c6367
xor edi, edi
lea ebx, [esi + 068h]
loc_5c6338:
mov eax, dword ptr [ebx - 010h]
test eax, eax
je short loc_5c634c
push edi
xor al, al
mov ecx, esi
call near ptr ?emit_dht@D3DX@@YGXPAUjpeg_compress_struct@1@HH@Z
add esp, 4
loc_5c634c:
cmp dword ptr [ebx], 0
je short loc_5c635e
push edi
mov al, 1
mov ecx, esi
call near ptr ?emit_dht@D3DX@@YGXPAUjpeg_compress_struct@1@HH@Z
add esp, 4
loc_5c635e:
inc edi
add ebx, 4
cmp edi, 4
jl short loc_5c6338
loc_5c6367:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], 0FFh
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
mov edi, 018h
jne short loc_5c639a
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c639a
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c639a:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], 0D9h
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c63c8
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c63c8
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c63c8:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
