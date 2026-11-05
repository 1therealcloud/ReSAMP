.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jinit_c_master_control@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
extern ?jinit_huff_encoder@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?jinit_marker_writer@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?transencode_coef_controller@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAUjvirt_barray_control@1@@Z:near
public ?transencode_master_selection@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAUjvirt_barray_control@1@@Z
public loc_5c856c
public loc_5c8585
public loc_5c858a
.text segment byte public use32 'CODE'
?transencode_master_selection@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAUjvirt_barray_control@1@@Z:
push 1
push esi
mov dword ptr [esi + 024h], 1
call near ptr ?jinit_c_master_control@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
mov al, byte ptr [esi + 0B1h]
add esp, 8
test al, al
push esi
je short loc_5c856c
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 1
mov ecx, dword ptr [esi]
call dword ptr [ecx]
jmp short loc_5c858a
loc_5c856c:
mov al, byte ptr [esi + 0D4h]
test al, al
je short loc_5c8585
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 030h
mov eax, dword ptr [esi]
call dword ptr [eax]
jmp short loc_5c858a
loc_5c8585:
call near ptr ?jinit_huff_encoder@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
loc_5c858a:
mov ecx, dword ptr [esp + 8]
add esp, 4
push ecx
mov eax, esi
call near ptr ?transencode_coef_controller@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAUjvirt_barray_control@1@@Z
push esi
call near ptr ?jinit_marker_writer@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov edx, dword ptr [esi + 4]
push esi
call dword ptr [edx + 018h]
mov eax, dword ptr [esi + 014Ch]
add esp, 0Ch
mov dword ptr [esp + 4], esi
jmp dword ptr [eax]
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
