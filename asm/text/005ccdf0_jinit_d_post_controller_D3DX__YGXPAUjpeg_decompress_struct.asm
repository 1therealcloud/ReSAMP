.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?start_pass_dpost@D3DX@@YGXPAUjpeg_decompress_struct@1@W4J_BUF_MODE@1@@Z:near
public ?jinit_d_post_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@H@Z
public loc_5cce43
public loc_5cce5b
.text segment byte public use32 'CODE'
?jinit_d_post_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@H@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
push edi
push 01Ch
push 1
push esi
call dword ptr [eax]
mov edi, eax
xor ecx, ecx
mov dword ptr [esi + 018Ch], edi
mov dword ptr [edi], offset ?start_pass_dpost@D3DX@@YGXPAUjpeg_decompress_struct@1@W4J_BUF_MODE@1@@Z
mov dword ptr [edi + 8], ecx
mov dword ptr [edi + 0Ch], ecx
mov al, byte ptr [esi + 04Ah]
add esp, 0Ch
db 03Ah,0C1h ; cmp al, cl
je short loc_5cce5b
cmp byte ptr [esp + 010h], cl
mov eax, dword ptr [esi + 0114h]
mov dword ptr [edi + 010h], eax
je short loc_5cce43
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 4
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
pop edi
pop esi
ret
loc_5cce43:
mov edx, dword ptr [esi + 064h]
imul edx, dword ptr [esi + 05Ch]
mov ecx, dword ptr [esi + 4]
push eax
push edx
push 1
push esi
call dword ptr [ecx + 8]
add esp, 010h
mov dword ptr [edi + 0Ch], eax
loc_5cce5b:
pop edi
pop esi
ret
db 090h,090h
.text ends
end
