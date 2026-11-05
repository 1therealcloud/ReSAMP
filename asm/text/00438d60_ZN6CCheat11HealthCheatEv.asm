.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern unk_b7cee7:byte
public _ZN6CCheat11HealthCheatEv
public loc_438dd9
public loc_438e18
public loc_438e3d
.text segment byte public use32 'CODE'
_ZN6CCheat11HealthCheatEv:
push ecx
movzx eax, byte ptr ds:[unk_b7cee7]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
push -1
fild dword ptr [esp + 4]
fstp dword ptr [esp + 4]
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esp + 4]
push 0
push -1
mov dword ptr [eax + 0540h], ecx
call near ptr _Z17FindPlayerVehicleib
add esp, 0Ch
test eax, eax
je near ptr loc_438e3d
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
push 0
push -1
mov dword ptr [eax + 04C0h], 0447A0000h
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0590h]
add esp, 010h
test ecx, ecx
je short loc_438dd9
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0590h]
add esp, 8
cmp ecx, 9
jne short loc_438e3d
loc_438dd9:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0590h]
add esp, 8
test ecx, ecx
push 0
push -1
jne short loc_438e18
call near ptr _Z17FindPlayerVehicleib
push 0
push -1
mov dword ptr [eax + 08E4h], 0
call near ptr _Z17FindPlayerVehicleib
mov edx, dword ptr [eax]
mov ecx, eax
add esp, 014h
jmp dword ptr [edx + 0C8h]
loc_438e18:
call near ptr _Z17FindPlayerVehicleib
push 0
push -1
mov dword ptr [eax + 07BCh], 0
call near ptr _Z17FindPlayerVehicleib
mov edx, dword ptr [eax]
mov ecx, eax
add esp, 014h
jmp dword ptr [edx + 0C8h]
loc_438e3d:
pop ecx
ret
db 090h
.text ends
end
