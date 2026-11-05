.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CCamera18GetGameCamPositionEv
.text segment byte public use32 'CODE'
_ZN7CCamera18GetGameCamPositionEv:
lea eax, [ecx + 0908h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
