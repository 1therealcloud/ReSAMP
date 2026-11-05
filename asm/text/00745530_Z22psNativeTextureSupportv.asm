.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9DeviceSupportsDXTTexture:near
public _Z22psNativeTextureSupportv
.text segment byte public use32 'CODE'
_Z22psNativeTextureSupportv:
jmp near ptr _RwD3D9DeviceSupportsDXTTexture
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
