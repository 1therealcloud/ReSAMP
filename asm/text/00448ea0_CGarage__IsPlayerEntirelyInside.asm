.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN7CGarage24IsEntityEntirelyInside3DEP7CEntityf:near
public CGarage__IsPlayerEntirelyInside
public loc_448ecb
.text segment byte public use32 'CODE'
CGarage__IsPlayerEntirelyInside:
push esi
push 0
push -1
mov esi, ecx
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
push 0
je short loc_448ecb
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
mov ecx, esi
push eax
call near ptr _ZN7CGarage24IsEntityEntirelyInside3DEP7CEntityf
pop esi
ret
loc_448ecb:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, esi
push eax
call near ptr _ZN7CGarage24IsEntityEntirelyInside3DEP7CEntityf
pop esi
ret
db 090h
.text ends
end
