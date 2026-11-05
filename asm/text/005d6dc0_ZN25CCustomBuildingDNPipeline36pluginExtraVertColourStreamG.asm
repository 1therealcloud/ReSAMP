.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN25CCustomBuildingDNPipeline36pluginExtraVertColourStreamGetSizeCBEPKvii
public loc_5d6dc9
.text segment byte public use32 'CODE'
_ZN25CCustomBuildingDNPipeline36pluginExtraVertColourStreamGetSizeCBEPKvii:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_5d6dc9
ret
loc_5d6dc9:
mov eax, dword ptr [eax + 014h]
lea eax, [eax*8 + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
