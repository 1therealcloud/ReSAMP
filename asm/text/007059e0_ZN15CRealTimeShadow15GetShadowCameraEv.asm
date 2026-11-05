.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CRealTimeShadow15GetShadowCameraEv
.text segment byte public use32 'CODE'
_ZN15CRealTimeShadow15GetShadowCameraEv:
lea eax, [ecx + 8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
