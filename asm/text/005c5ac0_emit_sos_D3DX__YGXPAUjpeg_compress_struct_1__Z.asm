.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
extern ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z:near
public ?emit_sos@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c5b1b
public loc_5c5b20
public loc_5c5b37
public loc_5c5b6c
public loc_5c5b9c
public loc_5c5b9e
public loc_5c5bd4
public loc_5c5beb
public loc_5c5c1f
public loc_5c5c52
public loc_5c5c90
.text segment byte public use32 'CODE'
?emit_sos@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push ebx
push esi
push edi
mov esi, eax
push 0DAh
call near ptr ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z
mov ebx, dword ptr [esi + 0E4h]
add esp, 4
lea ebx, [ebx + ebx*1 + 6]
call near ptr ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
mov eax, dword ptr [esi + 018h]
mov dl, byte ptr [esi + 0E4h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], dl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5b1b
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5b1b
mov eax, dword ptr [esi]
mov edi, 018h
mov dword ptr [eax + 014h], edi
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
jmp short loc_5c5b20
loc_5c5b1b:
mov edi, 018h
loc_5c5b20:
mov eax, dword ptr [esi + 0E4h]
push ebp
xor ebp, ebp
test eax, eax
jle near ptr loc_5c5beb
lea ebx, [esi + 0E8h]
loc_5c5b37:
mov eax, dword ptr [esi + 018h]
mov edi, dword ptr [ebx]
mov cl, byte ptr [edi]
mov edx, dword ptr [eax]
mov byte ptr [edx], cl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5b6c
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5b6c
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 018h
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5b6c:
mov al, byte ptr [esi + 0D4h]
test al, al
mov ecx, dword ptr [edi + 014h]
mov edx, dword ptr [edi + 018h]
je short loc_5c5b9e
mov eax, dword ptr [esi + 012Ch]
test eax, eax
jne short loc_5c5b9c
mov eax, dword ptr [esi + 0134h]
xor edx, edx
test eax, eax
je short loc_5c5b9e
mov al, byte ptr [esi + 0B1h]
test al, al
jne short loc_5c5b9e
loc_5c5b9c:
xor ecx, ecx
loc_5c5b9e:
mov eax, dword ptr [esi + 018h]
shl cl, 4
add cl, dl
mov edx, dword ptr [eax]
mov byte ptr [edx], cl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5bd4
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5bd4
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 018h
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c5bd4:
mov eax, dword ptr [esi + 0E4h]
inc ebp
add ebx, 4
cmp ebp, eax
jl near ptr loc_5c5b37
mov edi, 018h
loc_5c5beb:
mov eax, dword ptr [esi + 018h]
mov cl, byte ptr [esi + 012Ch]
mov edx, dword ptr [eax]
mov byte ptr [edx], cl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
pop ebp
mov dword ptr [eax + 4], ecx
jne short loc_5c5c1f
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5c1f
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5c1f:
mov eax, dword ptr [esi + 018h]
mov dl, byte ptr [esi + 0130h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], dl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5c52
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5c52
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], edi
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c5c52:
mov dl, byte ptr [esi + 0134h]
mov eax, dword ptr [esi + 018h]
mov bl, byte ptr [esi + 0138h]
mov ecx, dword ptr [eax]
shl dl, 4
add dl, bl
mov byte ptr [ecx], dl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5c90
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5c90
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], edi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5c90:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
