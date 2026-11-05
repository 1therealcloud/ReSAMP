.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jinit_marker_writer@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
public ?jpeg_write_tables@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5cfcf4
.text segment byte public use32 'CODE'
?jpeg_write_tables@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
cmp dword ptr [esi + 014h], 064h
je short loc_5cfcf4
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5cfcf4:
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx + 010h]
mov edx, dword ptr [esi + 018h]
push esi
call dword ptr [edx + 8]
push esi
call near ptr ?jinit_marker_writer@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov eax, dword ptr [esi + 014Ch]
push esi
call dword ptr [eax + 010h]
mov ecx, dword ptr [esi + 018h]
push esi
call dword ptr [ecx + 010h]
add esp, 014h
pop esi
ret
db 090h,090h,090h
.text ends
end
