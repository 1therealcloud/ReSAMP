.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?finish_output_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?master_selection@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?prepare_for_output_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
public ?jinit_master_decompress@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
.text segment byte public use32 'CODE'
?jinit_master_decompress@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
push 01Ch
push 1
push esi
call dword ptr [eax]
mov dword ptr [esi + 0180h], eax
add esp, 0Ch
mov dword ptr [eax], offset ?prepare_for_output_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov dword ptr [eax + 4], offset ?finish_output_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov byte ptr [eax + 8], 0
call near ptr ?master_selection@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
pop esi
ret
.text ends
end
