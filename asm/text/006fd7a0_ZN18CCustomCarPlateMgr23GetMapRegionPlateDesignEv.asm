.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CWeather13WeatherRegionE:byte
public _ZN18CCustomCarPlateMgr23GetMapRegionPlateDesignEv
public loc_6fd7b9
public loc_6fd7bc
.text segment byte public use32 'CODE'
_ZN18CCustomCarPlateMgr23GetMapRegionPlateDesignEv:
movsx eax, word ptr ds:[_ZN8CWeather13WeatherRegionE]
cmp eax, 1
je short loc_6fd7bc
cmp eax, 2
jle short loc_6fd7b9
cmp eax, 4
jg short loc_6fd7b9
mov al, 1
ret
loc_6fd7b9:
xor al, al
ret
loc_6fd7bc:
mov al, 2
ret
db 090h
.text ends
end
