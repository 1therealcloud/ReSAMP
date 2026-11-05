.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MAX_DISTANCE_PED_SHADOWS:byte
extern MAX_DISTANCE_PED_SHADOWS_SQR:byte
public sub_854a60
.text segment byte public use32 'CODE'
sub_854a60:
fld dword ptr ds:[MAX_DISTANCE_PED_SHADOWS]
fmul dword ptr ds:[MAX_DISTANCE_PED_SHADOWS]
fstp dword ptr ds:[MAX_DISTANCE_PED_SHADOWS_SQR]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
