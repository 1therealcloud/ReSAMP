.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z18psCameraShowRasterP8RwCamera:near
public _Z18RsCameraShowRasterP8RwCamera
.text segment byte public use32 'CODE'
_Z18RsCameraShowRasterP8RwCamera:
jmp near ptr _Z18psCameraShowRasterP8RwCamera
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
