.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPointLights9NumLightsE:byte
public _sub_53D580
.text segment byte public use32 'CODE'
_sub_53D580:
mov dword ptr ds:[_ZN12CPointLights9NumLightsE], 0
ret
db 090h,090h,090h,090h,090h
.text ends
end
