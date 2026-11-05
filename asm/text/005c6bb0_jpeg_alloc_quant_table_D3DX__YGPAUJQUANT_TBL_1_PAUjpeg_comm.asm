.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_alloc_quant_table@D3DX@@YGPAUJQUANT_TBL@1@PAUjpeg_common_struct@1@@Z
.text segment byte public use32 'CODE'
?jpeg_alloc_quant_table@D3DX@@YGPAUJQUANT_TBL@1@PAUjpeg_common_struct@1@@Z:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 4]
push 082h
push 0
push eax
call dword ptr [ecx]
add esp, 0Ch
mov byte ptr [eax + 080h], 0
ret
db 090h,090h,090h,090h
.text ends
end
