.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CWeather14NewWeatherTypeE:byte
extern _ZN8CWeather14OldWeatherTypeE:byte
extern _ZN8CWeather17ForcedWeatherTypeE:byte
public _ZN8CWeather15ForceWeatherNowEs
.text segment byte public use32 'CODE'
_ZN8CWeather15ForceWeatherNowEs:
mov ax, word ptr [esp + 4]
mov word ptr ds:[_ZN8CWeather17ForcedWeatherTypeE], ax
mov word ptr ds:[_ZN8CWeather14OldWeatherTypeE], ax
mov word ptr ds:[_ZN8CWeather14NewWeatherTypeE], ax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
