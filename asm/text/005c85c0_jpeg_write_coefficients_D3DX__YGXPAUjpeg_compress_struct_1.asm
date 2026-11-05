.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_suppress_tables@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
extern ?transencode_master_selection@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAUjvirt_barray_control@1@@Z:near
public ?jpeg_write_coefficients@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAUjvirt_barray_control@1@@Z
public loc_5c85e4
.text segment byte public use32 'CODE'
?jpeg_write_coefficients@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAUjvirt_barray_control@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
cmp dword ptr [esi + 014h], 064h
je short loc_5c85e4
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c85e4:
push 0
push esi
call near ptr ?jpeg_suppress_tables@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx + 010h]
mov edx, dword ptr [esi + 018h]
push esi
call dword ptr [edx + 8]
mov eax, dword ptr [esp + 01Ch]
push eax
call near ptr ?transencode_master_selection@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAUjvirt_barray_control@1@@Z
add esp, 014h
mov dword ptr [esi + 0D0h], 0
mov dword ptr [esi + 014h], 067h
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
