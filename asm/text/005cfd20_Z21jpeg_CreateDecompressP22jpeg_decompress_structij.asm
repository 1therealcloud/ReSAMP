.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jinit_input_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?jinit_marker_reader@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?jinit_memory_mgr@D3DX@@YGXPAUjpeg_common_struct@1@@Z:near
public _Z21jpeg_CreateDecompressP22jpeg_decompress_structij
public loc_5cfd53
public loc_5cfd7d
public loc_5cfdd0
.text segment byte public use32 'CODE'
_Z21jpeg_CreateDecompressP22jpeg_decompress_structij:
mov eax, dword ptr [esp + 8]
push ebp
push esi
mov esi, dword ptr [esp + 0Ch]
xor ebp, ebp
cmp eax, 03Eh
mov dword ptr [esi + 4], ebp
je short loc_5cfd53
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
loc_5cfd53:
mov eax, dword ptr [esp + 014h]
cmp eax, 01B0h
je short loc_5cfd7d
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 015h
mov edx, dword ptr [esi]
mov dword ptr [edx + 018h], 01B0h
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 01Ch], eax
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5cfd7d:
mov edx, dword ptr [esi]
push ebx
mov ebx, dword ptr [esi + 0Ch]
push edi
xor eax, eax
mov ecx, 06Ch
mov edi, esi
rep stosd
push esi
mov dword ptr [esi], edx
mov dword ptr [esi + 0Ch], ebx
mov byte ptr [esi + 010h], 1
call near ptr ?jinit_memory_mgr@D3DX@@YGXPAUjpeg_common_struct@1@@Z
add esp, 4
xor eax, eax
mov dword ptr [esi + 8], ebp
mov dword ptr [esi + 018h], ebp
mov dword ptr [esi + 090h], eax
mov dword ptr [esi + 094h], eax
mov dword ptr [esi + 098h], eax
pop edi
mov dword ptr [esi + 09Ch], eax
lea eax, [esi + 0B0h]
mov ecx, 4
pop ebx
mov edi, edi
loc_5cfdd0:
mov dword ptr [eax - 010h], ebp
mov dword ptr [eax], ebp
add eax, 4
dec ecx
jne short loc_5cfdd0
push esi
mov dword ptr [esi + 010Ch], ebp
call near ptr ?jinit_marker_reader@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
push esi
call near ptr ?jinit_input_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
add esp, 8
mov dword ptr [esi + 014h], 0C8h
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
