.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CAutomobile__GetRearHeightAboveRoad
.text segment byte public use32 'CODE'
CAutomobile__GetRearHeightAboveRoad:
fld dword ptr [ecx + 089Ch]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
