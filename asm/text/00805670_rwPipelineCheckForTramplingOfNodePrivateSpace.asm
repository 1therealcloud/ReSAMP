.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwPipelineCheckForTramplingOfNodePrivateSpace
.text segment byte public use32 'CODE'
__rwPipelineCheckForTramplingOfNodePrivateSpace:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
