.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern sub_429890:near
public sub_42f370
public loc_42f39f
.text segment byte public use32 'CODE'
sub_42f370:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_42f39f
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [esp + 0Ch]
add esp, 8
mov dword ptr [ecx + 041Ch], eax
mov dword ptr [esp + 4], ecx
jmp near ptr sub_429890
loc_42f39f:
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esp + 8]
add esp, 4
mov dword ptr [ecx + 041Ch], eax
mov dword ptr [esp + 4], ecx
jmp near ptr sub_429890
db 090h,090h,090h,090h
.text ends
end
