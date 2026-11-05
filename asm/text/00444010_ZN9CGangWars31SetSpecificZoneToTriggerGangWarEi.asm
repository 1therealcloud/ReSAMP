.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CGangWars14aSpecificZonesE:byte
extern _ZN9CGangWars16NumSpecificZonesE:byte
extern _ZN9CTheZones24FillZonesWithGangColoursEb:near
public _ZN9CGangWars31SetSpecificZoneToTriggerGangWarEi
.text segment byte public use32 'CODE'
_ZN9CGangWars31SetSpecificZoneToTriggerGangWarEi:
mov eax, dword ptr ds:[_ZN9CGangWars16NumSpecificZonesE]
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax*4 + _ZN9CGangWars14aSpecificZonesE], ecx
inc eax
mov dword ptr ds:[_ZN9CGangWars16NumSpecificZonesE], eax
mov dword ptr [esp + 4], 0
jmp near ptr _ZN9CTheZones24FillZonesWithGangColoursEb
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
