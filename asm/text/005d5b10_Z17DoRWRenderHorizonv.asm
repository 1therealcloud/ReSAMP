.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CClouds13RenderHorizonEv:near
public _Z17DoRWRenderHorizonv
.text segment byte public use32 'CODE'
_Z17DoRWRenderHorizonv:
jmp near ptr _ZN7CClouds13RenderHorizonEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
