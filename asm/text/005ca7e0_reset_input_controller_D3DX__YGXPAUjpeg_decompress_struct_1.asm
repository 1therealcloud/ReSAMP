.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?consume_markers@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
public ?reset_input_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
.text segment byte public use32 'CODE'
?reset_input_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 0190h]
mov dword ptr [eax], offset ?consume_markers@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
mov byte ptr [eax + 010h], 0
mov byte ptr [eax + 011h], 0
mov byte ptr [eax + 014h], 1
mov eax, dword ptr [esi]
push esi
call dword ptr [eax + 010h]
mov ecx, dword ptr [esi + 0194h]
push esi
call dword ptr [ecx]
add esp, 8
mov dword ptr [esi + 08Ch], 0
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
