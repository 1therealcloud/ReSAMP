.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_destroy@D3DX@@YGXPAUjpeg_common_struct@1@@Z:near
public _Z23jpeg_destroy_decompressP22jpeg_decompress_struct
.text segment byte public use32 'CODE'
_Z23jpeg_destroy_decompressP22jpeg_decompress_struct:
jmp near ptr ?jpeg_destroy@D3DX@@YGXPAUjpeg_common_struct@1@@Z
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
