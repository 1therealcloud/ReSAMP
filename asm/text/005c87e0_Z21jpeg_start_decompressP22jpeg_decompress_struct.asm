.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jinit_master_decompress@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?output_pass_setup@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
public _Z21jpeg_start_decompressP22jpeg_decompress_struct
public loc_5c8809
public loc_5c8810
public loc_5c8838
public loc_5c8848
public loc_5c8868
.text segment byte public use32 'CODE'
_Z21jpeg_start_decompressP22jpeg_decompress_struct:
push esi
mov esi, dword ptr [esp + 8]
cmp dword ptr [esi + 014h], 0CAh
jne short loc_5c8810
push esi
call near ptr ?jinit_master_decompress@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov al, byte ptr [esi + 040h]
add esp, 4
test al, al
je short loc_5c8809
mov dword ptr [esi + 014h], 0CFh
mov al, 1
pop esi
ret
loc_5c8809:
mov dword ptr [esi + 014h], 0CBh
loc_5c8810:
mov eax, dword ptr [esi + 014h]
cmp eax, 0CBh
jne short loc_5c8848
mov eax, dword ptr [esi + 0190h]
mov cl, byte ptr [eax + 010h]
test cl, cl
je short loc_5c8838
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 030h
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5c8838:
mov eax, dword ptr [esi + 07Ch]
mov dword ptr [esi + 084h], eax
call near ptr ?output_pass_setup@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
pop esi
ret
loc_5c8848:
cmp eax, 0CCh
je short loc_5c8868
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 014h
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 014h]
mov dword ptr [edx + 018h], eax
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c8868:
call near ptr ?output_pass_setup@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
pop esi
ret
db 090h
.text ends
end
