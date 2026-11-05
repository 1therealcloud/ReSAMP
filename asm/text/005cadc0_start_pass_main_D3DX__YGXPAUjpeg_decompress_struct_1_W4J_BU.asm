.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?make_funny_pointers@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?process_data_context_main@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAEPAII@Z:near
extern ?process_data_simple_main@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAEPAII@Z:near
public ?start_pass_main@D3DX@@YGXPAUjpeg_decompress_struct@1@W4J_BUF_MODE@1@@Z
public loc_5cadea
public loc_5cae17
.text segment byte public use32 'CODE'
?start_pass_main@D3DX@@YGXPAUjpeg_decompress_struct@1@W4J_BUF_MODE@1@@Z:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
push ebx
xor ebx, ebx
cmp ecx, ebx
push esi
mov esi, dword ptr [eax + 0184h]
je short loc_5cadea
mov ecx, dword ptr [eax]
mov dword ptr [ecx + 014h], 4
mov edx, dword ptr [eax]
push eax
call dword ptr [edx]
add esp, 4
pop esi
pop ebx
ret
loc_5cadea:
mov ecx, dword ptr [eax + 01A0h]
cmp byte ptr [ecx + 8], bl
je short loc_5cae17
push eax
mov dword ptr [esi + 4], offset ?process_data_context_main@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAEPAII@Z
call near ptr ?make_funny_pointers@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
add esp, 4
mov dword ptr [esi + 028h], ebx
mov dword ptr [esi + 02Ch], ebx
mov dword ptr [esi + 034h], ebx
mov byte ptr [esi + 018h], bl
mov dword ptr [esi + 01Ch], ebx
pop esi
pop ebx
ret
loc_5cae17:
mov byte ptr [esi + 018h], bl
mov dword ptr [esi + 01Ch], ebx
mov dword ptr [esi + 4], offset ?process_data_simple_main@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAEPAII@Z
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
