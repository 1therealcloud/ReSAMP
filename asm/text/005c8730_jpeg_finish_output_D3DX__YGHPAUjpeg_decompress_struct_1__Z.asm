.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_finish_output@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5c8757
public loc_5c8777
public loc_5c8793
public loc_5c87ba
public loc_5c87d3
.text segment byte public use32 'CODE'
?jpeg_finish_output@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
cmp dword ptr [esi + 014h], 0CEh
je short loc_5c8757
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c8757:
mov ecx, dword ptr [esi + 078h]
cmp ecx, dword ptr [esi + 060h]
jb short loc_5c8777
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 07Bh
mov edx, dword ptr [esi]
push -1
push esi
call dword ptr [edx + 4]
add esp, 8
xor eax, eax
pop esi
ret
loc_5c8777:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_5c8793
mov dword ptr [eax + 4], ecx
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 060h]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [esi + 8]
push esi
call dword ptr [edx]
add esp, 4
loc_5c8793:
mov eax, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [esi + 0118h]
imul edi, dword ptr [esi + 0114h]
cmp eax, edi
jae short loc_5c87ba
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 017h
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c87ba:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esi + 0188h]
push eax
push esi
call dword ptr [edx + 0Ch]
add esp, 8
test eax, eax
jne short loc_5c87d3
pop edi
pop esi
ret
loc_5c87d3:
add dword ptr [esi + 078h], edi
mov eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
