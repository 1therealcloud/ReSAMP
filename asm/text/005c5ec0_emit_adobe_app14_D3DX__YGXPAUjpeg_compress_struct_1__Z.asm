.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
extern ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z:near
public ?emit_adobe_app14@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c5f0f
public loc_5c5f3d
public loc_5c5f6b
public loc_5c5f99
public loc_5c5fc7
public loc_5c5ff3
public loc_5c5ff8
public loc_5c6000
public loc_5c6026
.text segment byte public use32 'CODE'
?emit_adobe_app14@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push ebx
push esi
push edi
mov esi, eax
push 0EEh
call near ptr ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z
add esp, 4
mov ebx, 0Eh
call near ptr ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], 041h
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
mov edi, 018h
jne short loc_5c5f0f
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5f0f
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5f0f:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], 064h
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5f3d
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5f3d
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5f3d:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], 06Fh
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5f6b
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5f6b
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5f6b:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], 062h
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5f99
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5f99
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5f99:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], 065h
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5fc7
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5fc7
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5fc7:
mov ebx, 064h
call near ptr ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
xor ebx, ebx
call near ptr ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
call near ptr ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
mov eax, dword ptr [esi + 040h]
sub eax, 3
je short loc_5c5ff8
sub eax, 2
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
je short loc_5c5ff3
mov byte ptr [ecx], bl
jmp short loc_5c6000
loc_5c5ff3:
mov byte ptr [ecx], 2
jmp short loc_5c6000
loc_5c5ff8:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], 1
loc_5c6000:
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c6026
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c6026
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c6026:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
