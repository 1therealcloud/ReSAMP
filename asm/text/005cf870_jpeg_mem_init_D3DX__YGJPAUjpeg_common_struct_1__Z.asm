.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_mem_init@D3DX@@YGJPAUjpeg_common_struct@1@@Z
.text segment byte public use32 'CODE'
?jpeg_mem_init@D3DX@@YGJPAUjpeg_common_struct@1@@Z:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
