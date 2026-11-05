.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
extern ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z:near
public ?emit_sof@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z
public loc_5c596c
public loc_5c5982
public loc_5c59b7
public loc_5c59f7
public loc_5c5a07
public loc_5c5a36
public loc_5c5a6e
public loc_5c5a9e
public loc_5c5aad
.text segment byte public use32 'CODE'
?emit_sof@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z:
push ebx
push ebp
push esi
push edi
mov esi, ecx
push eax
call near ptr ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z
mov eax, dword ptr [esi + 03Ch]
add esp, 4
lea ebx, [eax + eax*2 + 8]
call near ptr ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
mov ecx, dword ptr [esi + 020h]
mov eax, 0FFFFh
cmp ecx, eax
jg short loc_5c596c
cmp dword ptr [esi + 01Ch], eax
jle short loc_5c5982
loc_5c596c:
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 029h
mov edx, dword ptr [esi]
mov dword ptr [edx + 018h], eax
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5982:
mov eax, dword ptr [esi + 018h]
mov dl, byte ptr [esi + 038h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], dl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
mov ebp, 018h
jne short loc_5c59b7
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c59b7
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], ebp
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c59b7:
mov ebx, dword ptr [esi + 020h]
call near ptr ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
mov ebx, dword ptr [esi + 01Ch]
call near ptr ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
mov eax, dword ptr [esi + 018h]
mov cl, byte ptr [esi + 03Ch]
mov edx, dword ptr [eax]
mov byte ptr [edx], cl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c59f7
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c59f7
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], ebp
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c59f7:
mov eax, dword ptr [esi + 03Ch]
mov edi, dword ptr [esi + 044h]
xor ebx, ebx
test eax, eax
jle near ptr loc_5c5aad
loc_5c5a07:
mov eax, dword ptr [esi + 018h]
mov dl, byte ptr [edi]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], dl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5a36
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5a36
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], ebp
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c5a36:
mov dl, byte ptr [edi + 8]
mov eax, dword ptr [esi + 018h]
mov cl, byte ptr [edi + 0Ch]
shl dl, 4
add dl, cl
mov ecx, dword ptr [eax]
mov byte ptr [ecx], dl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5a6e
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5a6e
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], ebp
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5a6e:
mov eax, dword ptr [esi + 018h]
mov dl, byte ptr [edi + 010h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], dl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5a9e
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5a9e
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], ebp
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c5a9e:
mov eax, dword ptr [esi + 03Ch]
inc ebx
add edi, 054h
cmp ebx, eax
jl near ptr loc_5c5a07
loc_5c5aad:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
