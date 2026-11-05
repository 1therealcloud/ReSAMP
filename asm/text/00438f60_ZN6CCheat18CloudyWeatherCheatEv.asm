.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CWeather15ForceWeatherNowEs:near
public _ZN6CCheat18CloudyWeatherCheatEv
.text segment byte public use32 'CODE'
_ZN6CCheat18CloudyWeatherCheatEv:
push 4
call near ptr _ZN8CWeather15ForceWeatherNowEs
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
