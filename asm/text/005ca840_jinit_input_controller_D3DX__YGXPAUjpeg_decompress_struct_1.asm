.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?consume_markers@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
extern ?finish_input_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?reset_input_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?start_input_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
public ?jinit_input_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
.text segment byte public use32 'CODE'
?jinit_input_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
push 018h
push 0
push esi
call dword ptr [eax]
mov dword ptr [esi + 0190h], eax
add esp, 0Ch
mov dword ptr [eax], offset ?consume_markers@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
mov dword ptr [eax + 4], offset ?reset_input_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov dword ptr [eax + 8], offset ?start_input_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov dword ptr [eax + 0Ch], offset ?finish_input_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov byte ptr [eax + 010h], 0
mov byte ptr [eax + 011h], 0
mov byte ptr [eax + 014h], 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
