.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9GetCaps:near
public _RpAnisotGetMaxSupportedMaxAnisotropy
.text segment byte public use32 'CODE'
_RpAnisotGetMaxSupportedMaxAnisotropy:
call near ptr _RwD3D9GetCaps
mov al, byte ptr [eax + 06Ch]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
