.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?emit_adobe_app14@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?emit_jfif_app0@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z:near
public ?write_file_header@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c60e1
public loc_5c60f4
.text segment byte public use32 'CODE'
?write_file_header@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esi + 014Ch]
push 0D8h
call near ptr ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z
mov dword ptr [edi + 01Ch], 0
mov al, byte ptr [esi + 0C4h]
add esp, 4
test al, al
je short loc_5c60e1
mov eax, esi
call near ptr ?emit_jfif_app0@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
loc_5c60e1:
mov al, byte ptr [esi + 0CCh]
test al, al
pop edi
je short loc_5c60f4
mov eax, esi
pop esi
jmp near ptr ?emit_adobe_app14@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
loc_5c60f4:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
