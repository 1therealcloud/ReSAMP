.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CWeather15ForceWeatherNowEs:near
extern _ZN8CWeather4RainE:byte
extern _ZN8CWeather4WindE:byte
public _ZN6CCheat10StormCheatEv
.text segment byte public use32 'CODE'
_ZN6CCheat10StormCheatEv:
push 010h
call near ptr _ZN8CWeather15ForceWeatherNowEs
add esp, 4
mov dword ptr ds:[_ZN8CWeather4RainE], 03F800000h
mov dword ptr ds:[_ZN8CWeather4WindE], 03F800000h
ret
db 090h
.text ends
end
