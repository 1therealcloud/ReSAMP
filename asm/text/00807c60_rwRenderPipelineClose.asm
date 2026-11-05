.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rxPipelineClose:near
public __rwRenderPipelineClose
.text segment byte public use32 'CODE'
__rwRenderPipelineClose:
call near ptr __rxPipelineClose
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
