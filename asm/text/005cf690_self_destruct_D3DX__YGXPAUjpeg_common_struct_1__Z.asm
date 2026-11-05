.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?free_pool@D3DX@@YGXPAUjpeg_common_struct@1@H@Z:near
extern ?jpeg_free_small@D3DX@@YGXPAUjpeg_common_struct@1@PAXI@Z:near
extern ?jpeg_mem_term@D3DX@@YGXPAUjpeg_common_struct@1@@Z:near
public ?self_destruct@D3DX@@YGXPAUjpeg_common_struct@1@@Z
public loc_5cf6a0
.text segment byte public use32 'CODE'
?self_destruct@D3DX@@YGXPAUjpeg_common_struct@1@@Z:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, 1
jmp short loc_5cf6a0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5cf6a0:
push esi
push edi
call near ptr ?free_pool@D3DX@@YGXPAUjpeg_common_struct@1@H@Z
add esp, 8
dec esi
jns short loc_5cf6a0
mov eax, dword ptr [edi + 4]
push 054h
push eax
push edi
call near ptr ?jpeg_free_small@D3DX@@YGXPAUjpeg_common_struct@1@PAXI@Z
push edi
mov dword ptr [edi + 4], 0
call near ptr ?jpeg_mem_term@D3DX@@YGXPAUjpeg_common_struct@1@@Z
add esp, 010h
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
