.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFont16RenderFontBufferEv:near
public RenderFontBuffer
.text segment byte public use32 'CODE'
RenderFontBuffer:
jmp near ptr _ZN5CFont16RenderFontBufferEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
