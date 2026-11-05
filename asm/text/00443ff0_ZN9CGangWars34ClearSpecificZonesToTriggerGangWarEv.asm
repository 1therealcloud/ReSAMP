.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CGangWars16NumSpecificZonesE:byte
extern _ZN9CTheZones24FillZonesWithGangColoursEb:near
public _ZN9CGangWars34ClearSpecificZonesToTriggerGangWarEv
.text segment byte public use32 'CODE'
_ZN9CGangWars34ClearSpecificZonesToTriggerGangWarEv:
push 0
mov dword ptr ds:[_ZN9CGangWars16NumSpecificZonesE], 0
call near ptr _ZN9CTheZones24FillZonesWithGangColoursEb
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
