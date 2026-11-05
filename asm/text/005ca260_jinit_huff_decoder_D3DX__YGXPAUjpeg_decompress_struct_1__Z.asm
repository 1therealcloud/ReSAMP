.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?decode_mcu@D3DX@@YGHPAUjpeg_decompress_struct@1@PAPAY0EA@F@Z:near
extern ?start_pass_huff_decoder@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
public ?jinit_huff_decoder@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5ca293
.text segment byte public use32 'CODE'
?jinit_huff_decoder@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
push 0ACh
push 1
push esi
call dword ptr [eax]
mov dword ptr [esi + 0198h], eax
add esp, 0Ch
mov dword ptr [eax], offset ?start_pass_huff_decoder@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov dword ptr [eax + 4], offset ?decode_mcu@D3DX@@YGHPAUjpeg_decompress_struct@1@PAPAY0EA@F@Z
add eax, 028h
mov ecx, 4
xor edx, edx
pop esi
loc_5ca293:
mov dword ptr [eax + 010h], edx
mov dword ptr [eax], edx
add eax, 4
dec ecx
jne short loc_5ca293
ret
db 090h
.text ends
end
