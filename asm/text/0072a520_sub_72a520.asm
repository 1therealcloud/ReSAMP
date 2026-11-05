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
public sub_72a520
public loc_72a533
public loc_72a539
public loc_72a53f
public loc_72a545
public loc_72a54b
public loc_72a554
.text segment byte public use32 'CODE'
sub_72a520:
movsx eax, word ptr ds:[_ZN8CWeather13WeatherRegionE]
cmp eax, 4
db 077h,01Fh ; ja 0x72a54b
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x72a554]
dd offset loc_72a554
loc_72a533:
mov eax, offset WeatherTypesListLA
ret
loc_72a539:
mov eax, offset WeatherTypesListSF
ret
loc_72a53f:
mov eax, offset WeatherTypesListVegas
ret
loc_72a545:
mov eax, offset WeatherTypesListDesert
ret
loc_72a54b:
mov eax, offset WeatherTypesListDefault
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_72a554:
dd offset loc_72a54b
dd offset loc_72a533
dd offset loc_72a539
dd offset loc_72a53f
dd offset loc_72a545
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
