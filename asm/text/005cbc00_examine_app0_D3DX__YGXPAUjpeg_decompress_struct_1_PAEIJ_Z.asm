.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?examine_app0@D3DX@@YGXPAUjpeg_decompress_struct@1@PAEIJ@Z
public loc_5cbcc3
public loc_5cbd3d
public loc_5cbd71
public loc_5cbde2
public loc_5cbdfa
public loc_5cbe15
public loc_5cbe30
public loc_5cbe49
.text segment byte public use32 'CODE'
?examine_app0@D3DX@@YGXPAUjpeg_decompress_struct@1@PAEIJ@Z:
cmp eax, 0Eh
push ebp
lea ebp, [eax + ecx*1]
mov cl, 046h
jb near ptr loc_5cbd71
cmp byte ptr [edi], 04Ah
jne near ptr loc_5cbd71
cmp byte ptr [edi + 1], cl
jne near ptr loc_5cbd71
cmp byte ptr [edi + 2], 049h
jne near ptr loc_5cbd71
cmp byte ptr [edi + 3], cl
jne near ptr loc_5cbd71
mov dl, byte ptr [edi + 4]
test dl, dl
jne near ptr loc_5cbd71
mov byte ptr [esi + 0100h], 1
mov dl, byte ptr [edi + 5]
mov byte ptr [esi + 0101h], dl
mov al, byte ptr [edi + 6]
mov byte ptr [esi + 0102h], al
mov cl, byte ptr [edi + 7]
mov byte ptr [esi + 0103h], cl
movzx dx, byte ptr [edi + 8]
movzx ax, byte ptr [edi + 9]
shl edx, 8
add edx, eax
mov al, byte ptr [esi + 0101h]
mov word ptr [esi + 0104h], dx
movzx cx, byte ptr [edi + 0Ah]
movzx dx, byte ptr [edi + 0Bh]
shl ecx, 8
add ecx, edx
cmp al, 1
mov word ptr [esi + 0106h], cx
je short loc_5cbcc3
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 077h
movzx ecx, byte ptr [esi + 0101h]
mov edx, dword ptr [esi]
mov dword ptr [edx + 018h], ecx
movzx eax, byte ptr [esi + 0102h]
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 01Ch], eax
mov edx, dword ptr [esi]
push -1
push esi
call dword ptr [edx + 4]
add esp, 8
loc_5cbcc3:
mov eax, dword ptr [esi]
movzx ecx, byte ptr [esi + 0101h]
add eax, 018h
mov dword ptr [eax], ecx
movzx edx, byte ptr [esi + 0102h]
mov dword ptr [eax + 4], edx
movzx ecx, word ptr [esi + 0104h]
mov dword ptr [eax + 8], ecx
movzx edx, word ptr [esi + 0106h]
mov dword ptr [eax + 0Ch], edx
movzx ecx, byte ptr [esi + 0103h]
mov dword ptr [eax + 010h], ecx
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 057h
mov eax, dword ptr [esi]
push 1
push esi
call dword ptr [eax + 4]
mov cl, byte ptr [edi + 0Ch]
mov al, byte ptr [edi + 0Dh]
add esp, 8
or cl, al
je short loc_5cbd3d
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 05Ah
movzx eax, byte ptr [edi + 0Ch]
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 018h], eax
movzx edx, byte ptr [edi + 0Dh]
mov eax, dword ptr [esi]
mov dword ptr [eax + 01Ch], edx
mov ecx, dword ptr [esi]
push 1
push esi
call dword ptr [ecx + 4]
add esp, 8
loc_5cbd3d:
movzx eax, byte ptr [edi + 0Ch]
movzx edx, byte ptr [edi + 0Dh]
imul eax, edx
sub ebp, 0Eh
lea eax, [eax + eax*2]
cmp ebp, eax
je near ptr loc_5cbe49
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 058h
mov edx, dword ptr [esi]
mov dword ptr [edx + 018h], ebp
mov eax, dword ptr [esi]
push 1
push esi
call dword ptr [eax + 4]
add esp, 8
pop ebp
ret
loc_5cbd71:
cmp eax, 6
jb near ptr loc_5cbe30
cmp byte ptr [edi], 04Ah
jne near ptr loc_5cbe30
cmp byte ptr [edi + 1], cl
jne near ptr loc_5cbe30
mov cl, byte ptr [edi + 2]
mov al, 058h
db 03Ah,0C8h ; cmp cl, al
jne near ptr loc_5cbe30
cmp byte ptr [edi + 3], al
jne near ptr loc_5cbe30
mov al, byte ptr [edi + 4]
test al, al
jne near ptr loc_5cbe30
movzx eax, byte ptr [edi + 5]
sub eax, 010h
je short loc_5cbe15
dec eax
je short loc_5cbdfa
sub eax, 2
push 1
push esi
je short loc_5cbde2
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 059h
movzx edx, byte ptr [edi + 5]
mov eax, dword ptr [esi]
mov dword ptr [eax + 018h], edx
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 01Ch], ebp
mov edx, dword ptr [esi]
call dword ptr [edx + 4]
add esp, 8
pop ebp
ret
loc_5cbde2:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 06Eh
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 018h], ebp
mov edx, dword ptr [esi]
call dword ptr [edx + 4]
add esp, 8
pop ebp
ret
loc_5cbdfa:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 06Dh
mov ecx, dword ptr [esi]
push 1
mov dword ptr [ecx + 018h], ebp
mov edx, dword ptr [esi]
push esi
call dword ptr [edx + 4]
add esp, 8
pop ebp
ret
loc_5cbe15:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 06Ch
mov ecx, dword ptr [esi]
push 1
mov dword ptr [ecx + 018h], ebp
mov edx, dword ptr [esi]
push esi
call dword ptr [edx + 4]
add esp, 8
pop ebp
ret
loc_5cbe30:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 04Dh
mov ecx, dword ptr [esi]
push 1
mov dword ptr [ecx + 018h], ebp
mov edx, dword ptr [esi]
push esi
call dword ptr [edx + 4]
add esp, 8
loc_5cbe49:
pop ebp
ret
db 090h,090h,090h,090h,090h
.text ends
end
