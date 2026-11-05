.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?write_file_header@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?write_file_trailer@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?write_frame_header@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?write_marker_byte@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
extern ?write_marker_header@D3DX@@YGXPAUjpeg_compress_struct@1@HI@Z:near
extern ?write_scan_header@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?write_tables_only@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
public ?jinit_marker_writer@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
.text segment byte public use32 'CODE'
?jinit_marker_writer@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
push 020h
push 1
push esi
call dword ptr [eax]
mov dword ptr [esi + 014Ch], eax
add esp, 0Ch
mov dword ptr [eax], offset ?write_file_header@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov dword ptr [eax + 4], offset ?write_frame_header@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov dword ptr [eax + 8], offset ?write_scan_header@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov dword ptr [eax + 0Ch], offset ?write_file_trailer@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov dword ptr [eax + 010h], offset ?write_tables_only@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov dword ptr [eax + 014h], offset ?write_marker_header@D3DX@@YGXPAUjpeg_compress_struct@1@HI@Z
mov dword ptr [eax + 018h], offset ?write_marker_byte@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
mov dword ptr [eax + 01Ch], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
