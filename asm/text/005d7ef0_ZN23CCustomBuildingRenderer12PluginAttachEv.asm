.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CCustomBuildingDNPipeline27ExtraVertColourPluginAttachEv:near
public _ZN23CCustomBuildingRenderer12PluginAttachEv
.text segment byte public use32 'CODE'
_ZN23CCustomBuildingRenderer12PluginAttachEv:
call near ptr _ZN25CCustomBuildingDNPipeline27ExtraVertColourPluginAttachEv
neg eax
sbb eax, eax
neg eax
ret
db 090h,090h,090h,090h
.text ends
end
