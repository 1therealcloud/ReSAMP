.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile20SpawnFlyingComponentEij:near
extern _ZN14CDamageManager13SetDoorStatusE6eDoorsj:near
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEiP7CEntity:near
extern _ZN8CVehicle22SetComponentVisibilityEP7RwFramej:near
extern _ZNK14CDamageManager13GetDoorStatusE6eDoors:near
extern unk_858ee8:byte
public _ZN11CAutomobile26RemoveBonnetInPedCollisionEv
public loc_6aa230
public loc_6aa288
.text segment byte public use32 'CODE'
_ZN11CAutomobile26RemoveBonnetInPedCollisionEv:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0688h]
test eax, eax
je short loc_6aa288
lea ebx, [esi + 05A0h]
push 0
mov ecx, ebx
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
cmp eax, 1
je short loc_6aa230
push 0
mov ecx, ebx
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
cmp eax, 3
jne short loc_6aa288
loc_6aa230:
fld dword ptr [esi + 05C4h]
fld dword ptr [esi + 05B8h]
fmul dword ptr ds:[unk_858ee8]
fcompp
fnstsw ax
test ah, 5
jp short loc_6aa288
push edi
push 2
push 010h
mov ecx, esi
call near ptr _ZN11CAutomobile20SpawnFlyingComponentEij
mov edi, eax
push edi
push 05Dh
lea ecx, [esi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEiP7CEntity
mov eax, dword ptr [esi + 0688h]
push 0
push eax
mov ecx, esi
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
push 4
push 0
mov ecx, ebx
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
mov eax, edi
pop edi
pop esi
pop ebx
ret
loc_6aa288:
pop esi
xor eax, eax
pop ebx
ret
db 090h,090h,090h
.text ends
end
