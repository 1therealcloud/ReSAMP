.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CCustomBuildingPipeline11DestroyPipeEv:near
extern _ZN25CCustomBuildingDNPipeline11DestroyPipeEv:near
public _ZN23CCustomBuildingRenderer8ShutdownEv
.text segment byte public use32 'CODE'
_ZN23CCustomBuildingRenderer8ShutdownEv:
call near ptr _ZN23CCustomBuildingPipeline11DestroyPipeEv
jmp near ptr _ZN25CCustomBuildingDNPipeline11DestroyPipeEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
