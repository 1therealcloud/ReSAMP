.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
extern ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z:near
public ?write_marker_header@D3DX@@YGXPAUjpeg_compress_struct@1@HI@Z
public loc_5c6054
.text segment byte public use32 'CODE'
?write_marker_header@D3DX@@YGXPAUjpeg_compress_struct@1@HI@Z:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 018h]
cmp edi, 0FFFDh
jbe short loc_5c6054
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 0Bh
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c6054:
mov edx, dword ptr [esp + 014h]
push edx
call near ptr ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z
add esp, 4
lea ebx, [edi + 2]
call near ptr ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
