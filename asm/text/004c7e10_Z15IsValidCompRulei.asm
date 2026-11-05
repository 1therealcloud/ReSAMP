.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CWeather14NewWeatherTypeE:byte
extern _ZN8CWeather14OldWeatherTypeE:byte
public _Z15IsValidCompRulei
public loc_4c7e41
.text segment byte public use32 'CODE'
_Z15IsValidCompRulei:
mov eax, dword ptr [esp + 4]
sub eax, 2
jne short loc_4c7e41
mov cx, word ptr ds:[_ZN8CWeather14OldWeatherTypeE]
cmp cx, 010h
je short loc_4c7e41
mov ax, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
db 066h,03Dh,010h,00h ; cmp ax, 0x10
je short loc_4c7e41
cmp cx, 8
je short loc_4c7e41
db 066h,03Dh,08h,00h ; cmp ax, 8
je short loc_4c7e41
xor al, al
ret
loc_4c7e41:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
