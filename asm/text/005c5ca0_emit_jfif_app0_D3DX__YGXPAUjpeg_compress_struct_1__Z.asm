.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
extern ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z:near
public ?emit_jfif_app0@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c5cef
public loc_5c5d1d
public loc_5c5d4b
public loc_5c5d79
public loc_5c5da7
public loc_5c5dda
public loc_5c5e0d
public loc_5c5e40
public loc_5c5e86
public loc_5c5eb4
.text segment byte public use32 'CODE'
?emit_jfif_app0@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push ebx
push esi
push edi
mov esi, eax
push 0E0h
call near ptr ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z
add esp, 4
mov ebx, 010h
call near ptr ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], 04Ah
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
mov edi, 018h
jne short loc_5c5cef
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5cef
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5cef:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], 046h
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5d1d
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5d1d
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5d1d:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], 049h
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5d4b
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5d4b
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5d4b:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], 046h
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5d79
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5d79
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5d79:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], 0
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5da7
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5da7
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5da7:
mov eax, dword ptr [esi + 018h]
mov dl, byte ptr [esi + 0C5h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], dl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5dda
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5dda
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], edi
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c5dda:
mov eax, dword ptr [esi + 018h]
mov cl, byte ptr [esi + 0C6h]
mov edx, dword ptr [eax]
mov byte ptr [edx], cl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5e0d
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5e0d
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5e0d:
mov eax, dword ptr [esi + 018h]
mov dl, byte ptr [esi + 0C7h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], dl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5e40
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5e40
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], edi
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c5e40:
movzx ebx, word ptr [esi + 0C8h]
call near ptr ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
movzx ebx, word ptr [esi + 0CAh]
call near ptr ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [eax]
mov byte ptr [edx], 0
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5e86
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5e86
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], edi
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c5e86:
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [eax]
mov byte ptr [edx], 0
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5eb4
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5eb4
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], edi
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c5eb4:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
