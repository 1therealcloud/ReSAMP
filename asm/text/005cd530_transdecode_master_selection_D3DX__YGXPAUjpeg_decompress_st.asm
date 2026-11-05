.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jinit_d_coef_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@H@Z:near
extern ?jinit_huff_decoder@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
public ?transdecode_master_selection@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5cd54e
public loc_5cd567
public loc_5cd56c
public loc_5cd5a5
public loc_5cd5b7
public loc_5cd5bc
public loc_5cd5e6
.text segment byte public use32 'CODE'
?transdecode_master_selection@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
mov al, byte ptr [esi + 0C9h]
test al, al
mov byte ptr [esi + 040h], 1
push esi
je short loc_5cd54e
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 1
mov ecx, dword ptr [esi]
call dword ptr [ecx]
jmp short loc_5cd56c
loc_5cd54e:
mov al, byte ptr [esi + 0C8h]
test al, al
je short loc_5cd567
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 030h
mov eax, dword ptr [esi]
call dword ptr [eax]
jmp short loc_5cd56c
loc_5cd567:
call near ptr ?jinit_huff_decoder@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
loc_5cd56c:
add esp, 4
push 1
push esi
call near ptr ?jinit_d_coef_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@H@Z
mov ecx, dword ptr [esi + 4]
push esi
call dword ptr [ecx + 018h]
mov edx, dword ptr [esi + 0190h]
push esi
call dword ptr [edx + 8]
mov ecx, dword ptr [esi + 8]
add esp, 010h
test ecx, ecx
je short loc_5cd5e6
mov al, byte ptr [esi + 0C8h]
test al, al
je short loc_5cd5a5
mov eax, dword ptr [esi + 024h]
lea eax, [eax + eax*2 + 2]
jmp short loc_5cd5bc
loc_5cd5a5:
mov eax, dword ptr [esi + 0190h]
mov dl, byte ptr [eax + 010h]
test dl, dl
je short loc_5cd5b7
mov eax, dword ptr [esi + 024h]
jmp short loc_5cd5bc
loc_5cd5b7:
mov eax, 1
loc_5cd5bc:
mov dword ptr [ecx + 4], 0
mov ecx, dword ptr [esi + 011Ch]
mov edx, dword ptr [esi + 8]
imul ecx, eax
mov dword ptr [edx + 8], ecx
mov eax, dword ptr [esi + 8]
mov dword ptr [eax + 0Ch], 0
mov ecx, dword ptr [esi + 8]
mov dword ptr [ecx + 010h], 1
loc_5cd5e6:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
