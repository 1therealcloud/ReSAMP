.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CGarage__IsEntityEntirelyOutside:near
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
public CGarage__IsPlayerEntirelyOutside
public loc_448e80
.text segment byte public use32 'CODE'
CGarage__IsPlayerEntirelyOutside:
push esi
push 0
push -1
mov esi, ecx
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_448e80
mov eax, dword ptr [esp + 8]
push eax
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
mov ecx, esi
push eax
call near ptr CGarage__IsEntityEntirelyOutside
pop esi
ret 4
loc_448e80:
mov ecx, dword ptr [esp + 8]
push ecx
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, esi
push eax
call near ptr CGarage__IsEntityEntirelyOutside
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
