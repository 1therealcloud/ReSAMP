.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_start_output@D3DX@@YGHPAUjpeg_decompress_struct@1@H@Z
public loc_5c86b7
public loc_5c86d7
public loc_5c86f3
.text segment byte public use32 'CODE'
?jpeg_start_output@D3DX@@YGHPAUjpeg_decompress_struct@1@H@Z:
push esi
mov esi, dword ptr [esp + 8]
cmp dword ptr [esi + 014h], 0CDh
je short loc_5c86b7
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c86b7:
mov ecx, dword ptr [esi + 078h]
cmp ecx, dword ptr [esi + 060h]
jb short loc_5c86d7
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
loc_5c86d7:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_5c86f3
mov dword ptr [eax + 4], ecx
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 060h]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [esi + 8]
push esi
call dword ptr [edx]
add esp, 4
loc_5c86f3:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 0184h]
push ecx
mov ecx, dword ptr [esp + 010h]
lea edx, [esp + 0Ch]
push edx
push ecx
push esi
mov dword ptr [esp + 018h], 0
call dword ptr [eax + 4]
mov ecx, dword ptr [esi + 078h]
mov eax, dword ptr [esp + 018h]
add ecx, eax
add esp, 010h
mov dword ptr [esi + 078h], ecx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
