.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CGangWars31TerritoryUnderControlPercentageE:byte
public _sub_4746E0
.text segment byte public use32 'CODE'
_sub_4746E0:
fld dword ptr ds:[_ZN9CGangWars31TerritoryUnderControlPercentageE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
