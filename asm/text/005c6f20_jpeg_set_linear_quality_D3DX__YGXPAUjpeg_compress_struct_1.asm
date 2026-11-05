.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_add_quant_table@D3DX@@YGXPAUjpeg_compress_struct@1@HPBIHH@Z:near
extern unk_86b350:byte
extern unk_86b450:byte
public ?jpeg_set_linear_quality@D3DX@@YGXPAUjpeg_compress_struct@1@HH@Z
.text segment byte public use32 'CODE'
?jpeg_set_linear_quality@D3DX@@YGXPAUjpeg_compress_struct@1@HH@Z:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, dword ptr [esp + 014h]
push esi
push edi
push offset unk_86b450
push 0
push ebx
call near ptr ?jpeg_add_quant_table@D3DX@@YGXPAUjpeg_compress_struct@1@HPBIHH@Z
push esi
push edi
push offset unk_86b350
push 1
push ebx
call near ptr ?jpeg_add_quant_table@D3DX@@YGXPAUjpeg_compress_struct@1@HPBIHH@Z
add esp, 028h
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
