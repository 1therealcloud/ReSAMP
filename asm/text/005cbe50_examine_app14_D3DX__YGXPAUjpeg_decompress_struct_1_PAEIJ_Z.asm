.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?examine_app14@D3DX@@YGXPAUjpeg_decompress_struct@1@PAEIJ@Z
public loc_5cbed9
.text segment byte public use32 'CODE'
?examine_app14@D3DX@@YGXPAUjpeg_decompress_struct@1@PAEIJ@Z:
cmp ecx, 0Ch
jb near ptr loc_5cbed9
cmp byte ptr [eax], 041h
jne short loc_5cbed9
cmp byte ptr [eax + 1], 064h
jne short loc_5cbed9
cmp byte ptr [eax + 2], 06Fh
jne short loc_5cbed9
cmp byte ptr [eax + 3], 062h
jne short loc_5cbed9
cmp byte ptr [eax + 4], 065h
jne short loc_5cbed9
movzx edx, byte ptr [eax + 7]
movzx ecx, byte ptr [eax + 8]
push ebx
movzx ebx, byte ptr [eax + 0Bh]
push ebp
movzx ebp, byte ptr [eax + 5]
push edi
movzx edi, byte ptr [eax + 9]
shl edx, 8
add edx, ecx
movzx ecx, byte ptr [eax + 0Ah]
movzx eax, byte ptr [eax + 6]
shl edi, 8
add edi, ecx
mov ecx, dword ptr [esi]
add ecx, 018h
shl ebp, 8
add ebp, eax
mov dword ptr [ecx], ebp
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], edi
mov dword ptr [ecx + 0Ch], ebx
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 04Ch
mov edx, dword ptr [esi]
push 1
push esi
call dword ptr [edx + 4]
add esp, 8
pop edi
pop ebp
mov byte ptr [esi + 0109h], bl
mov byte ptr [esi + 0108h], 1
pop ebx
ret
loc_5cbed9:
mov eax, dword ptr [esi]
mov edx, dword ptr [esp + 4]
mov dword ptr [eax + 014h], 04Eh
mov eax, dword ptr [esi]
add ecx, edx
mov dword ptr [eax + 018h], ecx
mov ecx, dword ptr [esi]
push 1
push esi
call dword ptr [ecx + 4]
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
