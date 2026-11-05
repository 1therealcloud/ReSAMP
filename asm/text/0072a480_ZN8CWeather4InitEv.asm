.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CWeather__LastRainCheck:byte
extern _ZN8CWeather13WeatherRegionE:byte
extern _ZN8CWeather14NewWeatherTypeE:byte
extern _ZN8CWeather14OldWeatherTypeE:byte
extern _ZN8CWeather17ForcedWeatherTypeE:byte
extern _ZN8CWeather17WeatherTypeInListE:byte
extern _ZN8CWeather18InterpolationValueE:byte
extern _ZN8CWeather4RainE:byte
extern unk_c812ac:byte
extern unk_c812b0:byte
extern unk_c812b4:byte
extern unk_c812b8:byte
extern unk_c812c0:byte
extern unk_c812f4:byte
extern unk_c81334:byte
public _ZN8CWeather4InitEv
.text segment byte public use32 'CODE'
_ZN8CWeather4InitEv:
xor eax, eax
mov word ptr ds:[_ZN8CWeather14NewWeatherTypeE], ax
mov word ptr ds:[_ZN8CWeather14OldWeatherTypeE], ax
mov word ptr ds:[_ZN8CWeather13WeatherRegionE], ax
mov dword ptr ds:[_ZN8CWeather18InterpolationValueE], eax
mov dword ptr ds:[_ZN8CWeather17WeatherTypeInListE], eax
mov word ptr ds:[_ZN8CWeather17ForcedWeatherTypeE], 0FFFFh
mov dword ptr ds:[unk_c812c0], eax
mov byte ptr ds:[unk_c812ac], al
mov dword ptr ds:[_ZN8CWeather4RainE], eax
mov dword ptr ds:[unk_c812f4], eax
mov dword ptr ds:[unk_c812b0], eax
mov dword ptr ds:[unk_c81334], eax
mov dword ptr ds:[unk_c812b8], eax
mov dword ptr ds:[unk_c812b4], eax
mov dword ptr ds:[CWeather__LastRainCheck], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
