.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13psMouseSetPosP5RwV2d:near
public _Z13RsMouseSetPosP5RwV2d
.text segment byte public use32 'CODE'
_Z13RsMouseSetPosP5RwV2d:
jmp near ptr _Z13psMouseSetPosP5RwV2d
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
