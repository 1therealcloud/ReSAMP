.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CWeather17ForcedWeatherTypeE:byte
public _ZN8CWeather14ReleaseWeatherEv
.text segment byte public use32 'CODE'
_ZN8CWeather14ReleaseWeatherEv:
mov word ptr ds:[_ZN8CWeather17ForcedWeatherTypeE], 0FFFFh
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
