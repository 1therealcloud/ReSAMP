.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN17CEventVehicleDiedC2EP8CVehicle:near
extern _ZN17CEventVehicleDiedD2Ev:near
extern _ZN7CDarkel20RegisterKillByPlayerEPK4CPed11eWeaponTypebi:near
extern _eh_handler_6d1c80:near
public _ZN8CVehicle17KillPedsInVehicleEv
public loc_6d1cc4
public loc_6d1cfd
public loc_6d1d10
public loc_6d1d2f
public loc_6d1d69
public loc_6d1d79
.text segment byte public use32 'CODE'
_ZN8CVehicle17KillPedsInVehicleEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6d1c80
push eax
mov dword ptr fs:[0], esp
sub esp, 028h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0460h]
xor ebx, ebx
cmp eax, ebx
je short loc_6d1cfd
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
jne short loc_6d1cc4
mov eax, dword ptr [esi + 0460h]
push ebx
push ebx
push 033h
push eax
call near ptr _ZN7CDarkel20RegisterKillByPlayerEPK4CPed11eWeaponTypebi
add esp, 010h
loc_6d1cc4:
push esi
lea ecx, [esp + 0Ch]
call near ptr _ZN17CEventVehicleDiedC2EP8CVehicle
mov ecx, dword ptr [esi + 0460h]
mov eax, dword ptr [ecx + 047Ch]
push ebx
lea edx, [esp + 0Ch]
push edx
lea ecx, [eax + 068h]
mov dword ptr [esp + 040h], ebx
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 8]
mov dword ptr [esp + 038h], 0FFFFFFFFh
call near ptr _ZN17CEventVehicleDiedD2Ev
loc_6d1cfd:
mov al, byte ptr [esi + 0488h]
test al, al
jbe short loc_6d1d79
push edi
lea edi, [esi + 0464h]
mov edi, edi
loc_6d1d10:
cmp dword ptr [edi], 0
je short loc_6d1d69
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
jne short loc_6d1d2f
mov eax, dword ptr [edi]
push 0
push 0
push 033h
push eax
call near ptr _ZN7CDarkel20RegisterKillByPlayerEPK4CPed11eWeaponTypebi
add esp, 010h
loc_6d1d2f:
push esi
lea ecx, [esp + 024h]
call near ptr _ZN17CEventVehicleDiedC2EP8CVehicle
mov ecx, dword ptr [edi]
mov eax, dword ptr [ecx + 047Ch]
push 0
lea edx, [esp + 024h]
push edx
lea ecx, [eax + 068h]
mov dword ptr [esp + 044h], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 020h]
mov dword ptr [esp + 03Ch], 0FFFFFFFFh
call near ptr _ZN17CEventVehicleDiedD2Ev
loc_6d1d69:
movzx eax, byte ptr [esi + 0488h]
inc ebx
add edi, 4
cmp ebx, eax
jl short loc_6d1d10
pop edi
loc_6d1d79:
mov ecx, dword ptr [esp + 030h]
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
