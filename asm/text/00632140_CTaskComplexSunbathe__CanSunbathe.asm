.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN8CWeather14NewWeatherTypeE:byte
extern dummy_62F2D0:near
public CTaskComplexSunbathe__CanSunbathe
public loc_632184
public loc_63218a
.text segment byte public use32 'CODE'
CTaskComplexSunbathe__CanSunbathe:
mov al, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
cmp al, 0Ah
jb short loc_63218a
cmp al, 012h
jae short loc_63218a
mov ax, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
db 066h,03Dh,01h,00h ; cmp ax, 1
je short loc_632184
db 066h,03Dh,03h,00h ; cmp ax, 3
je short loc_632184
db 066h,03Dh,0Eh,00h ; cmp ax, 0xe
je short loc_632184
db 066h,03Dh,05h,00h ; cmp ax, 5
je short loc_632184
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
je short loc_632184
db 066h,03Dh,012h,00h ; cmp ax, 0x12
je short loc_632184
push eax
call near ptr dummy_62F2D0
add esp, 4
test al, al
je short loc_63218a
loc_632184:
mov eax, 1
ret
loc_63218a:
xor eax, eax
ret
db 090h,090h,090h
.text ends
end
