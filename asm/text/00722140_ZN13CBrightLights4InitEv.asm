.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CBrightLights15NumBrightLightsE:byte
public _ZN13CBrightLights4InitEv
.text segment byte public use32 'CODE'
_ZN13CBrightLights4InitEv:
mov dword ptr ds:[_ZN13CBrightLights15NumBrightLightsE], 0
ret
db 090h,090h,090h,090h,090h
.text ends
end
