.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12psGrabScreenP8RwCamera:near
public _Z12RsGrabScreenP8RwCamera
.text segment byte public use32 'CODE'
_Z12RsGrabScreenP8RwCamera:
jmp near ptr _Z12psGrabScreenP8RwCamera
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
