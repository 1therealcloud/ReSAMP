.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CCustomBuildingPipeline10CreatePipeEv:near
extern _ZN25CCustomBuildingDNPipeline10CreatePipeEv:near
public _ZN23CCustomBuildingRenderer10InitialiseEv
public loc_5d7eca
.text segment byte public use32 'CODE'
_ZN23CCustomBuildingRenderer10InitialiseEv:
call near ptr _ZN23CCustomBuildingPipeline10CreatePipeEv
test eax, eax
jne short loc_5d7eca
ret
loc_5d7eca:
call near ptr _ZN25CCustomBuildingDNPipeline10CreatePipeEv
neg eax
sbb eax, eax
neg eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
