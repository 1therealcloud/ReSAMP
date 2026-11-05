.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?finish_pass_master@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?initial_setup@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?pass_startup@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?prepare_for_pass@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
public ?jinit_c_master_control@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
public loc_5c6ae5
public loc_5c6af5
public loc_5c6b04
public loc_5c6b1d
public loc_5c6b20
public loc_5c6b3d
.text segment byte public use32 'CODE'
?jinit_c_master_control@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 4]
push edi
push 020h
push 1
push esi
call dword ptr [eax]
mov edi, eax
mov dword ptr [esi + 013Ch], edi
xor ebx, ebx
add esp, 0Ch
mov dword ptr [edi], offset ?prepare_for_pass@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov dword ptr [edi + 4], offset ?pass_startup@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov dword ptr [edi + 8], offset ?finish_pass_master@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov byte ptr [edi + 0Dh], bl
call near ptr ?initial_setup@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
cmp dword ptr [esi + 0ACh], ebx
je short loc_5c6ae5
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 030h
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
jmp short loc_5c6af5
loc_5c6ae5:
mov byte ptr [esi + 0D4h], bl
mov dword ptr [esi + 0A8h], 1
loc_5c6af5:
cmp byte ptr [esi + 0D4h], bl
je short loc_5c6b04
mov byte ptr [esi + 0B2h], 1
loc_5c6b04:
cmp byte ptr [esp + 014h], bl
je short loc_5c6b1d
mov dl, byte ptr [esi + 0B2h]
xor eax, eax
db 03Ah,0D3h ; cmp dl, bl
sete al
inc eax
mov dword ptr [edi + 010h], eax
jmp short loc_5c6b20
loc_5c6b1d:
mov dword ptr [edi + 010h], ebx
loc_5c6b20:
mov dword ptr [edi + 01Ch], ebx
mov dword ptr [edi + 014h], ebx
cmp byte ptr [esi + 0B2h], bl
je short loc_5c6b3d
mov ecx, dword ptr [esi + 0A8h]
shl ecx, 1
mov dword ptr [edi + 018h], ecx
pop edi
pop esi
pop ebx
ret
loc_5c6b3d:
mov edx, dword ptr [esi + 0A8h]
mov dword ptr [edi + 018h], edx
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
