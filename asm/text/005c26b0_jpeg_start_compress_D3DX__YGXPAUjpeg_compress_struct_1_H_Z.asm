.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jinit_compress_master@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?jpeg_suppress_tables@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
public ?jpeg_start_compress@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
public loc_5c26d4
public loc_5c26e7
.text segment byte public use32 'CODE'
?jpeg_start_compress@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:
push esi
mov esi, dword ptr [esp + 8]
cmp dword ptr [esi + 014h], 064h
je short loc_5c26d4
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c26d4:
mov al, byte ptr [esp + 0Ch]
test al, al
je short loc_5c26e7
push 0
push esi
call near ptr ?jpeg_suppress_tables@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
add esp, 8
loc_5c26e7:
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx + 010h]
mov edx, dword ptr [esi + 018h]
push esi
call dword ptr [edx + 8]
push esi
call near ptr ?jinit_compress_master@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov eax, dword ptr [esi + 013Ch]
push esi
call dword ptr [eax]
mov dl, byte ptr [esi + 0B0h]
xor ecx, ecx
add esp, 010h
test dl, dl
setne cl
mov dword ptr [esi + 0D0h], 0
add ecx, 065h
mov dword ptr [esi + 014h], ecx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
