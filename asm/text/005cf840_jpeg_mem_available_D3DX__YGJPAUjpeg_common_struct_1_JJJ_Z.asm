.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_mem_available@D3DX@@YGJPAUjpeg_common_struct@1@JJJ@Z
.text segment byte public use32 'CODE'
?jpeg_mem_available@D3DX@@YGJPAUjpeg_common_struct@1@JJJ@Z:
mov eax, dword ptr [esp + 0Ch]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
