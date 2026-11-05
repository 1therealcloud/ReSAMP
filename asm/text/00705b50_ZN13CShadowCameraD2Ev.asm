.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CShadowCamera7DestroyEv:near
public _ZN13CShadowCameraD2Ev
.text segment byte public use32 'CODE'
_ZN13CShadowCameraD2Ev:
jmp near ptr _ZN13CShadowCamera7DestroyEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
