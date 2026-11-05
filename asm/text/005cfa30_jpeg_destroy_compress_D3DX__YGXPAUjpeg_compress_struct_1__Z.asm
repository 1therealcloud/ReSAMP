.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_destroy@D3DX@@YGXPAUjpeg_common_struct@1@@Z:near
public ?jpeg_destroy_compress@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
.text segment byte public use32 'CODE'
?jpeg_destroy_compress@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
jmp near ptr ?jpeg_destroy@D3DX@@YGXPAUjpeg_common_struct@1@@Z
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
