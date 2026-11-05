.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?updateTownID@CWeather@@QAEXPAURwV3D@@@Z:near
extern WeatherTypesListDefault:byte
extern WeatherTypesListDesert:byte
extern WeatherTypesListLA:byte
extern WeatherTypesListSF:byte
extern WeatherTypesListVegas:byte
extern _Z15FindPlayerCoorsi:near
extern _ZN8CWeather13WeatherRegionE:byte
extern _ZN8CWeather14NewWeatherTypeE:byte
extern _ZN8CWeather14OldWeatherTypeE:byte
extern _ZN8CWeather17ForcedWeatherTypeE:byte
public ?updateWeatherTownID@CPlayer@@QAEX@Z
public loc_72a7bf
public loc_72a7c6
public loc_72a7cd
public loc_72a7d4
public loc_72a7db
public loc_72a7e0
public loc_72a800
.text segment byte public use32 'CODE'
?updateWeatherTownID@CPlayer@@QAEX@Z:
sub esp, 0Ch
db 08Dh,044h,024h,00h ; lea eax, [esp]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
lea ecx, [esp + 8]
push ecx
call near ptr ?updateTownID@CWeather@@QAEXPAURwV3D@@@Z
movsx eax, word ptr ds:[_ZN8CWeather13WeatherRegionE]
add esp, 0Ch
cmp eax, 4
db 077h,023h ; ja 0x72a7db
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x72a800]
dd offset loc_72a800
loc_72a7bf:
mov eax, offset WeatherTypesListLA
jmp short loc_72a7e0
loc_72a7c6:
mov eax, offset WeatherTypesListSF
jmp short loc_72a7e0
loc_72a7cd:
mov eax, offset WeatherTypesListVegas
jmp short loc_72a7e0
loc_72a7d4:
mov eax, offset WeatherTypesListDesert
jmp short loc_72a7e0
loc_72a7db:
mov eax, offset WeatherTypesListDefault
loc_72a7e0:
movsx ax, byte ptr [eax]
mov word ptr ds:[_ZN8CWeather17ForcedWeatherTypeE], 0FFFFh
mov word ptr ds:[_ZN8CWeather14OldWeatherTypeE], ax
mov word ptr ds:[_ZN8CWeather14NewWeatherTypeE], ax
add esp, 0Ch
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_72a800:
dd offset loc_72a7db
dd offset loc_72a7bf
dd offset loc_72a7c6
dd offset loc_72a7cd
dd offset loc_72a7d4
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
