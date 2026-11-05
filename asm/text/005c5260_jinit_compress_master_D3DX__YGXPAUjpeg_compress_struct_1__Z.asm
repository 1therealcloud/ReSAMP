.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jinit_c_coef_controller@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
extern ?jinit_c_main_controller@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
extern ?jinit_c_master_control@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
extern ?jinit_c_prep_controller@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
extern ?jinit_color_converter@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?jinit_downsampler@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?jinit_forward_dct@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?jinit_huff_encoder@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?jinit_marker_writer@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
public ?jinit_compress_master@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c5291
public loc_5c52b4
public loc_5c52cd
public loc_5c52d2
public loc_5c52ee
public loc_5c52f2
.text segment byte public use32 'CODE'
?jinit_compress_master@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
push 0
push esi
call near ptr ?jinit_c_master_control@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
mov al, byte ptr [esi + 0B0h]
add esp, 8
test al, al
jne short loc_5c5291
push esi
call near ptr ?jinit_color_converter@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
push esi
call near ptr ?jinit_downsampler@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
push 0
push esi
call near ptr ?jinit_c_prep_controller@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
add esp, 010h
loc_5c5291:
push esi
call near ptr ?jinit_forward_dct@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov al, byte ptr [esi + 0B1h]
add esp, 4
test al, al
push esi
je short loc_5c52b4
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 1
mov ecx, dword ptr [esi]
call dword ptr [ecx]
jmp short loc_5c52d2
loc_5c52b4:
mov al, byte ptr [esi + 0D4h]
test al, al
je short loc_5c52cd
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 030h
mov eax, dword ptr [esi]
call dword ptr [eax]
jmp short loc_5c52d2
loc_5c52cd:
call near ptr ?jinit_huff_encoder@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
loc_5c52d2:
mov eax, dword ptr [esi + 0A8h]
add esp, 4
cmp eax, 1
jg short loc_5c52ee
mov al, byte ptr [esi + 0B2h]
test al, al
jne short loc_5c52ee
xor al, al
jmp short loc_5c52f2
loc_5c52ee:
xor eax, eax
mov al, 1
loc_5c52f2:
push eax
push esi
call near ptr ?jinit_c_coef_controller@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
push 0
push esi
call near ptr ?jinit_c_main_controller@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
push esi
call near ptr ?jinit_marker_writer@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov ecx, dword ptr [esi + 4]
push esi
call dword ptr [ecx + 018h]
mov edx, dword ptr [esi + 014Ch]
push esi
call dword ptr [edx]
add esp, 01Ch
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
