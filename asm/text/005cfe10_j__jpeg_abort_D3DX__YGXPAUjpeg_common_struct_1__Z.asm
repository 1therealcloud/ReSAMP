.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_abort@D3DX@@YGXPAUjpeg_common_struct@1@@Z:near
public j_?jpeg_abort@D3DX@@YGXPAUjpeg_common_struct@1@@Z
.text segment byte public use32 'CODE'
j_?jpeg_abort@D3DX@@YGXPAUjpeg_common_struct@1@@Z:
jmp near ptr ?jpeg_abort@D3DX@@YGXPAUjpeg_common_struct@1@@Z
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
