.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16GetFrameNodeNameP7RwFrame:near
public _Z23RpAnimBlendFrameGetNameP7RwFrame
.text segment byte public use32 'CODE'
_Z23RpAnimBlendFrameGetNameP7RwFrame:
jmp near ptr _Z16GetFrameNodeNameP7RwFrame
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
