.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?latch_quant_tables@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?per_scan_setup@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
public ?start_input_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
.text segment byte public use32 'CODE'
?start_input_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
call near ptr ?per_scan_setup@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov ebx, esi
call near ptr ?latch_quant_tables@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov eax, dword ptr [esi + 0198h]
push esi
call dword ptr [eax]
mov ecx, dword ptr [esi + 0188h]
push esi
call dword ptr [ecx]
mov edx, dword ptr [esi + 0188h]
mov eax, dword ptr [esi + 0190h]
mov ecx, dword ptr [edx + 4]
add esp, 8
pop esi
mov dword ptr [eax], ecx
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
