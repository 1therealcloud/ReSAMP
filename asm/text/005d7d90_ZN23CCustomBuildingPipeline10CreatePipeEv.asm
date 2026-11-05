.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CCustomBuildingPipeline11ObjPipelineE:byte
extern _ZN23CCustomBuildingPipeline19CreateCustomObjPipeEv:near
public _ZN23CCustomBuildingPipeline10CreatePipeEv
.text segment byte public use32 'CODE'
_ZN23CCustomBuildingPipeline10CreatePipeEv:
call near ptr _ZN23CCustomBuildingPipeline19CreateCustomObjPipeEv
xor ecx, ecx
test eax, eax
setne cl
mov dword ptr ds:[_ZN23CCustomBuildingPipeline11ObjPipelineE], eax
mov eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
