.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCullZones9CamNoRainEv:near
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock20ms_nGameClockMinutesE:byte
extern _ZN8CWeather8WetRoadsE:byte
extern _ZN8CWeather9FoggynessE:byte
extern g_blendDistInv_:byte
extern unk_871e78:byte
extern unk_c0bc5c:byte
public _ZN8CVehicle22GetVehicleLightsStatusEv
public loc_6d55ed
public loc_6d5606
public loc_6d563a
public loc_6d563c
public loc_6d563e
public loc_6d565e
public loc_6d5662
public loc_6d5691
.text segment byte public use32 'CODE'
_ZN8CVehicle22GetVehicleLightsStatusEv:
push ecx
mov al, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
push ebx
xor bl, bl
cmp al, 014h
push esi
mov esi, ecx
ja short loc_6d563c
cmp al, 013h
mov cl, byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE]
jbe short loc_6d55ed
xor edx, edx
mov dl, byte ptr [esi + 020h]
push edi
movzx di, cl
and edx, 03Fh
cmp di, dx
pop edi
ja short loc_6d563c
loc_6d55ed:
cmp al, 6
jb short loc_6d563c
cmp al, 7
jae short loc_6d5606
xor eax, eax
mov al, byte ptr [esi + 020h]
movzx cx, cl
and eax, 03Fh
cmp cx, ax
jb short loc_6d563c
loc_6d5606:
movzx edx, word ptr [esi + 020h]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_871e78]
fld dword ptr ds:[_ZN8CWeather9FoggynessE]
fcomp st(1)
fnstsw ax
test ah, 041h
je short loc_6d563a
fld dword ptr ds:[_ZN8CWeather8WetRoadsE]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_6d563e
jmp short loc_6d563c
loc_6d563a:
fstp st(0)
loc_6d563c:
mov bl, 1
loc_6d563e:
fld dword ptr [esi + 012Ch]
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 5
jp short loc_6d565e
call near ptr _ZN10CCullZones9CamNoRainEv
test al, al
je short loc_6d565e
mov bl, 1
jmp short loc_6d5662
loc_6d565e:
test bl, bl
je short loc_6d5691
loc_6d5662:
mov esi, dword ptr [esi + 0460h]
test esi, esi
je short loc_6d5691
mov eax, dword ptr [esi + 0598h]
cmp eax, 7
jl short loc_6d5691
cmp eax, 010h
jg short loc_6d5691
test byte ptr [esi + 020h], 1
je short loc_6d5691
mov al, byte ptr ds:[unk_c0bc5c]
test al, al
je short loc_6d5691
pop esi
xor al, al
pop ebx
pop ecx
ret
loc_6d5691:
pop esi
mov al, bl
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
