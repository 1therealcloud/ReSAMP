.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CWeather17ForcedWeatherTypeE:byte
public CWeather__forceWeather
.text segment byte public use32 'CODE'
CWeather__forceWeather:
mov ax, word ptr [esp + 4]
mov word ptr ds:[_ZN8CWeather17ForcedWeatherTypeE], ax
ret
db 090h,090h,090h,090h
.text ends
end
