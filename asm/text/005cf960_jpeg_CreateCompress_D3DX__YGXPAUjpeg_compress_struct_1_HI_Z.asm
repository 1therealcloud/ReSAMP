.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jinit_memory_mgr@D3DX@@YGXPAUjpeg_common_struct@1@@Z:near
public ?jpeg_CreateCompress@D3DX@@YGXPAUjpeg_compress_struct@1@HI@Z
public loc_5cf993
public loc_5cf9bd
public loc_5cfa01
.text segment byte public use32 'CODE'
?jpeg_CreateCompress@D3DX@@YGXPAUjpeg_compress_struct@1@HI@Z:
mov eax, dword ptr [esp + 8]
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
xor ebx, ebx
cmp eax, 03Eh
mov dword ptr [esi + 4], ebx
je short loc_5cf993
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 0Ch
mov edx, dword ptr [esi]
mov dword ptr [edx + 018h], 03Eh
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 01Ch], eax
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5cf993:
mov eax, dword ptr [esp + 014h]
cmp eax, 0168h
je short loc_5cf9bd
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 015h
mov edx, dword ptr [esi]
mov dword ptr [edx + 018h], 0168h
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 01Ch], eax
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5cf9bd:
mov edx, dword ptr [esi]
push ebp
mov ebp, dword ptr [esi + 0Ch]
push edi
xor eax, eax
mov ecx, 05Ah
mov edi, esi
rep stosd
push esi
mov dword ptr [esi], edx
mov dword ptr [esi + 0Ch], ebp
mov byte ptr [esi + 010h], bl
call near ptr ?jinit_memory_mgr@D3DX@@YGXPAUjpeg_common_struct@1@@Z
add esp, 4
xor eax, eax
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi + 044h], ebx
mov dword ptr [esi + 048h], eax
mov dword ptr [esi + 04Ch], eax
mov dword ptr [esi + 050h], eax
pop edi
mov dword ptr [esi + 054h], eax
lea eax, [esi + 068h]
mov ecx, 4
pop ebp
loc_5cfa01:
mov dword ptr [eax - 010h], ebx
mov dword ptr [eax], ebx
add eax, 4
dec ecx
jne short loc_5cfa01
mov dword ptr [esi + 0160h], ebx
mov dword ptr [esi + 030h], ebx
mov dword ptr [esi + 034h], 03FF00000h
mov dword ptr [esi + 014h], 064h
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
