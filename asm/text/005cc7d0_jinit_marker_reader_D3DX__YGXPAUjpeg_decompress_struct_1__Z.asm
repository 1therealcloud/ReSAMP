.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?get_interesting_appn@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
extern ?read_markers@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
extern ?read_restart_marker@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
extern ?reset_marker_reader@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?skip_variable@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
public ?jinit_marker_reader@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5cc813
.text segment byte public use32 'CODE'
?jinit_marker_reader@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 4]
push 0A8h
xor ebx, ebx
push ebx
push esi
call dword ptr [eax]
mov dword ptr [esi + 0194h], eax
add esp, 0Ch
mov dword ptr [eax], offset ?reset_marker_reader@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov dword ptr [eax + 4], offset ?read_markers@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
mov dword ptr [eax + 8], offset ?read_restart_marker@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
mov dword ptr [eax + 018h], offset ?skip_variable@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
mov dword ptr [eax + 05Ch], ebx
lea ecx, [eax + 060h]
mov edx, 010h
loc_5cc813:
mov dword ptr [ecx - 044h], offset ?skip_variable@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
mov dword ptr [ecx], ebx
add ecx, 4
dec edx
jne short loc_5cc813
mov ecx, offset ?get_interesting_appn@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [eax + 054h], ecx
mov eax, dword ptr [esi + 0194h]
mov dword ptr [esi + 0C4h], ebx
mov dword ptr [esi + 07Ch], ebx
mov dword ptr [esi + 017Ch], ebx
pop esi
mov byte ptr [eax + 0Ch], bl
mov byte ptr [eax + 0Dh], bl
mov dword ptr [eax + 014h], ebx
mov dword ptr [eax + 0A0h], ebx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
