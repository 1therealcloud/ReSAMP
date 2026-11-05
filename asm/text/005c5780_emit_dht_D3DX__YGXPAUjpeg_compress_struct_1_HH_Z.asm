.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
extern ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z:near
public ?emit_dht@D3DX@@YGXPAUjpeg_compress_struct@1@HH@Z
public loc_5c579e
public loc_5c57a8
public loc_5c57c6
public loc_5c57f0
public loc_5c5863
public loc_5c5870
public loc_5c58a8
public loc_5c58b4
public loc_5c58e9
public loc_5c58ee
public loc_5c58f7
.text segment byte public use32 'CODE'
?emit_dht@D3DX@@YGXPAUjpeg_compress_struct@1@HH@Z:
push ecx
push esi
test al, al
mov eax, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
je short loc_5c579e
mov edi, dword ptr [esi + eax*4 + 068h]
add eax, 010h
mov dword ptr [esp + 8], edi
mov dword ptr [esp + 010h], eax
jmp short loc_5c57a8
loc_5c579e:
mov ecx, dword ptr [esi + eax*4 + 058h]
mov dword ptr [esp + 8], ecx
mov edi, ecx
loc_5c57a8:
test edi, edi
jne short loc_5c57c6
mov edx, dword ptr [esi]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [edx + 014h], 032h
mov eax, dword ptr [esi]
mov dword ptr [eax + 018h], ecx
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5c57c6:
mov al, byte ptr [edi + 0111h]
test al, al
jne near ptr loc_5c58f7
push ebx
push ebp
push 0C4h
call near ptr ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z
add esp, 4
xor ebp, ebp
lea eax, [edi + 7]
mov ecx, 2
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c57f0:
movzx edi, byte ptr [eax - 5]
movzx edx, byte ptr [eax - 6]
add edx, edi
movzx edi, byte ptr [eax - 4]
add edx, edi
movzx edi, byte ptr [eax - 3]
add edx, edi
movzx edi, byte ptr [eax - 2]
add edx, edi
movzx edi, byte ptr [eax - 1]
add edx, edi
movzx edi, byte ptr [eax + 1]
add edx, edi
movzx edi, byte ptr [eax]
add edi, ebp
add eax, 8
dec ecx
lea ebp, [edi + edx*1]
jne short loc_5c57f0
lea ebx, [ebp + 013h]
call near ptr ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov dl, byte ptr [esp + 018h]
mov byte ptr [ecx], dl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5863
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5863
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 018h
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c5863:
mov edi, 1
jmp short loc_5c5870
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c5870:
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [eax]
mov ebx, dword ptr [esp + 010h]
mov cl, byte ptr [edi + ebx*1]
mov byte ptr [edx], cl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c58a8
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c58a8
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 018h
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c58a8:
inc edi
cmp edi, 010h
jle short loc_5c5870
xor edi, edi
test ebp, ebp
jle short loc_5c58ee
loc_5c58b4:
mov eax, dword ptr [esi + 018h]
mov dl, byte ptr [ebx + edi*1 + 011h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], dl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c58e9
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c58e9
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 018h
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c58e9:
inc edi
cmp edi, ebp
jl short loc_5c58b4
loc_5c58ee:
pop ebp
mov byte ptr [ebx + 0111h], 1
pop ebx
loc_5c58f7:
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
