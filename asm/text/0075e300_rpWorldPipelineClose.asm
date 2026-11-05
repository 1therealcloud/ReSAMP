.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpDestroyPlatformAtomicPipelines:near
extern __rpDestroyPlatformMaterialPipelines:near
extern __rpDestroyPlatformWorldSectorPipelines:near
public __rpWorldPipelineClose
.text segment byte public use32 'CODE'
__rpWorldPipelineClose:
call near ptr __rpDestroyPlatformWorldSectorPipelines
call near ptr __rpDestroyPlatformAtomicPipelines
jmp near ptr __rpDestroyPlatformMaterialPipelines
db 090h
.text ends
end
