.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?fullsize_downsample@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAE2@Z:near
extern ?h2v1_downsample_orig@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAE2@Z:near
extern ?h2v2_downsample_orig@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAE2@Z:near
extern ?int_downsample@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAE2@Z:near
extern ?sep_downsample@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAPAEI1I@Z:near
extern ?start_pass_downsample@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
public ?jinit_downsampler@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c7e37
public loc_5c7e55
public loc_5c7e74
public loc_5c7e8d
public loc_5c7ea7
public loc_5c7ec3
public loc_5c7ed4
public loc_5c7ef0
.text segment byte public use32 'CODE'
?jinit_downsampler@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 4]
push 01Ch
push 1
push esi
call dword ptr [eax]
mov ebx, eax
mov dword ptr [esi + 0154h], ebx
mov dword ptr [ebx], offset ?start_pass_downsample@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov dword ptr [ebx + 4], offset ?sep_downsample@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAPAEI1I@Z
mov byte ptr [ebx + 8], 0
mov al, byte ptr [esi + 0B3h]
add esp, 0Ch
test al, al
je short loc_5c7e37
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 019h
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5c7e37:
mov ecx, dword ptr [esi + 03Ch]
test ecx, ecx
mov eax, dword ptr [esi + 044h]
mov dword ptr [esp + 0Ch], 0
jle near ptr loc_5c7ef0
push ebp
push edi
lea edi, [eax + 0Ch]
add ebx, 0Ch
loc_5c7e55:
mov ecx, dword ptr [edi - 4]
mov eax, dword ptr [esi + 0D8h]
cmp ecx, eax
jne short loc_5c7e74
mov edx, dword ptr [edi]
cmp edx, dword ptr [esi + 0DCh]
jne short loc_5c7e74
mov dword ptr [ebx], offset ?fullsize_downsample@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAE2@Z
jmp short loc_5c7ed4
loc_5c7e74:
lea edx, [ecx + ecx*1]
cmp edx, eax
jne short loc_5c7ea7
mov ebp, dword ptr [edi]
cmp ebp, dword ptr [esi + 0DCh]
jne short loc_5c7e8d
mov dword ptr [ebx], offset ?h2v1_downsample_orig@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAE2@Z
jmp short loc_5c7ed4
loc_5c7e8d:
cmp edx, eax
jne short loc_5c7ea7
mov edx, dword ptr [edi]
mov ebp, dword ptr [esi + 0DCh]
shl edx, 1
cmp edx, ebp
jne short loc_5c7ea7
mov dword ptr [ebx], offset ?h2v2_downsample_orig@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAE2@Z
jmp short loc_5c7ed4
loc_5c7ea7:
cdq
idiv ecx
test edx, edx
jne short loc_5c7ec3
mov eax, dword ptr [esi + 0DCh]
cdq
idiv dword ptr [edi]
test edx, edx
jne short loc_5c7ec3
mov dword ptr [ebx], offset ?int_downsample@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAE2@Z
jmp short loc_5c7ed4
loc_5c7ec3:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 026h
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c7ed4:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esi + 03Ch]
inc eax
add ebx, 4
add edi, 054h
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_5c7e55
pop edi
pop ebp
loc_5c7ef0:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
