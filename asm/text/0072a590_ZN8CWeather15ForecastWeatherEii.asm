.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern WeatherTypesListDefault:byte
extern WeatherTypesListDesert:byte
extern WeatherTypesListLA:byte
extern WeatherTypesListSF:byte
extern WeatherTypesListVegas:byte
extern _ZN8CWeather13WeatherRegionE:byte
extern _ZN8CWeather17WeatherTypeInListE:byte
public _ZN8CWeather15ForecastWeatherEii
public loc_72a5b0
public loc_72a5c0
public loc_72a5cc
public loc_72a5d3
public loc_72a5da
public loc_72a5e1
public loc_72a5e8
public loc_72a5ed
public loc_72a5fa
public loc_72a601
public loc_72a608
.text segment byte public use32 'CODE'
_ZN8CWeather15ForecastWeatherEii:
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
xor edx, edx
test ebp, ebp
push edi
db 07Ch,05Ch ; jl 0x72a5fa
movsx edi, word ptr ds:[_ZN8CWeather13WeatherRegionE]
mov ebx, dword ptr [esp + 014h]
mov esi, dword ptr ds:[_ZN8CWeather17WeatherTypeInListE]
nop
loc_72a5b0:
lea ecx, [esi + edx*1]
and ecx, 08000003Fh
jns short loc_72a5c0
dec ecx
or ecx, 0FFFFFFC0h
inc ecx
loc_72a5c0:
cmp edi, 4
db 077h,023h ; ja 0x72a5e8
db 0FFh,024h,0BDh ; jmp dword ptr [edi*4 + 0x72a608]
dd offset loc_72a608
loc_72a5cc:
mov eax, offset WeatherTypesListLA
jmp short loc_72a5ed
loc_72a5d3:
mov eax, offset WeatherTypesListSF
jmp short loc_72a5ed
loc_72a5da:
mov eax, offset WeatherTypesListVegas
jmp short loc_72a5ed
loc_72a5e1:
mov eax, offset WeatherTypesListDesert
jmp short loc_72a5ed
loc_72a5e8:
mov eax, offset WeatherTypesListDefault
loc_72a5ed:
movsx eax, byte ptr [eax + ecx*1]
cmp eax, ebx
je short loc_72a601
inc edx
cmp edx, ebp
db 07Eh,0B6h ; jle 0x72a5b0
loc_72a5fa:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_72a601:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
loc_72a608:
dd offset loc_72a5e8
dd offset loc_72a5cc
dd offset loc_72a5d3
dd offset loc_72a5da
dd offset loc_72a5e1
nop
nop
nop
nop
.text ends
end
