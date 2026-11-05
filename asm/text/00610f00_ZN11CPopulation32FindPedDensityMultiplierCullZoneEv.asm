.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCullZones9FewerPedsEv:near
extern fOne:byte
extern unk_858cc8:byte
public _ZN11CPopulation32FindPedDensityMultiplierCullZoneEv
public loc_610f10
.text segment byte public use32 'CODE'
_ZN11CPopulation32FindPedDensityMultiplierCullZoneEv:
call near ptr _ZN10CCullZones9FewerPedsEv
test al, al
je short loc_610f10
fld dword ptr ds:[unk_858cc8]
ret
loc_610f10:
fld dword ptr ds:[fOne]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
