.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpUVAnimCustomDataStreamGetSize
.text segment byte public use32 'CODE'
__rpUVAnimCustomDataStreamGetSize:
mov eax, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
