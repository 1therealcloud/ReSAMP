.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CWeather13WeatherRegionE:byte
extern unk_858c4c:byte
extern unk_859a90:byte
extern unk_859a94:byte
extern unk_859f80:byte
extern unk_872a78:byte
extern unk_872a7c:byte
extern unk_872a80:byte
extern unk_872a84:byte
extern unk_872a88:byte
extern unk_872a8c:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public ?updateTownID@CWeather@@QAEXPAURwV3D@@@Z
public loc_72a651
public loc_72a656
public loc_72a686
public loc_72a6b5
public loc_72a6f5
public loc_72a735
public loc_72a782
public loc_72a78b
.text segment byte public use32 'CODE'
?updateTownID@CWeather@@QAEXPAURwV3D@@@Z:
mov eax, dword ptr ds:[unk_b6f03c]
sub esp, 0Ch
test eax, eax
je short loc_72a651
add eax, 030h
jmp short loc_72a656
loc_72a651:
mov eax, offset unk_b6f02c
loc_72a656:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [esp + 010h]
test eax, eax
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov dword ptr [esp + 4], edx
je short loc_72a686
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov dword ptr [esp + 4], edx
mov dword ptr [esp + 8], eax
loc_72a686:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 041h
jne short loc_72a6b5
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_872a8c]
fnstsw ax
test ah, 041h
jne short loc_72a6b5
mov word ptr ds:[_ZN8CWeather13WeatherRegionE], 3
add esp, 0Ch
ret
loc_72a6b5:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_872a88]
fnstsw ax
test ah, 041h
jne short loc_72a6f5
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 5
jp short loc_72a6f5
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_872a84]
fnstsw ax
test ah, 041h
jne short loc_72a6f5
mov word ptr ds:[_ZN8CWeather13WeatherRegionE], 4
add esp, 0Ch
ret
loc_72a6f5:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_872a80]
fnstsw ax
test ah, 5
jp short loc_72a735
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_872a7c]
fnstsw ax
test ah, 041h
jne short loc_72a735
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_872a78]
fnstsw ax
test ah, 5
jp short loc_72a735
mov word ptr ds:[_ZN8CWeather13WeatherRegionE], 2
add esp, 0Ch
ret
loc_72a735:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_859f80]
fnstsw ax
test ah, 041h
jne short loc_72a782
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_859a94]
fnstsw ax
test ah, 5
jp short loc_72a782
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_859a90]
fnstsw ax
test ah, 041h
jne short loc_72a782
fld dword ptr [esp + 4]
mov word ptr ds:[_ZN8CWeather13WeatherRegionE], 1
fcomp dword ptr ds:[unk_872a88]
fnstsw ax
test ah, 5
jnp short loc_72a78b
loc_72a782:
mov word ptr ds:[_ZN8CWeather13WeatherRegionE], 0
loc_72a78b:
add esp, 0Ch
ret
db 090h
.text ends
end
