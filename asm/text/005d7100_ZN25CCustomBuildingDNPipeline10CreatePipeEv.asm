.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CCustomBuildingDNPipeline11ObjPipelineE:byte
extern _ZN25CCustomBuildingDNPipeline19CreateCustomObjPipeEv:near
public _ZN25CCustomBuildingDNPipeline10CreatePipeEv
.text segment byte public use32 'CODE'
_ZN25CCustomBuildingDNPipeline10CreatePipeEv:
call near ptr _ZN25CCustomBuildingDNPipeline19CreateCustomObjPipeEv
xor ecx, ecx
test eax, eax
setne cl
mov dword ptr ds:[_ZN25CCustomBuildingDNPipeline11ObjPipelineE], eax
mov eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
