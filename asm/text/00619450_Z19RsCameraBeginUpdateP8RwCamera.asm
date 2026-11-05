.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _psCameraBeginUpdate:near
public _Z19RsCameraBeginUpdateP8RwCamera
.text segment byte public use32 'CODE'
_Z19RsCameraBeginUpdateP8RwCamera:
jmp near ptr _psCameraBeginUpdate
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
