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
public _ZN11CAutomobile7PopDoorEi6eDoorsb
public loc_6adf2e
public loc_6adf39
public loc_6adf50
public loc_6adf6c
.text segment byte public use32 'CODE'
_ZN11CAutomobile7PopDoorEi6eDoorsb:
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
mov esi, ecx
lea ebx, [esi + 05A0h]
push ebp
mov ecx, ebx
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
cmp al, 4
je short loc_6adf6c
mov al, byte ptr [esp + 018h]
test al, al
push edi
mov edi, dword ptr [esp + 014h]
je short loc_6adf50
mov eax, edi
sub eax, 0
mov ecx, esi
je short loc_6adf39
dec eax
je short loc_6adf2e
push 2
push edi
call near ptr _ZN11CAutomobile20SpawnFlyingComponentEij
jmp short loc_6adf50
loc_6adf2e:
push 4
push 1
call near ptr _ZN11CAutomobile20SpawnFlyingComponentEij
jmp short loc_6adf50
loc_6adf39:
push 3
push 0
call near ptr _ZN11CAutomobile20SpawnFlyingComponentEij
push eax
push 05Dh
lea ecx, [esi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEiP7CEntity
loc_6adf50:
push 4
push ebp
mov ecx, ebx
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
mov eax, dword ptr [esi + edi*4 + 0648h]
push 0
push eax
mov ecx, esi
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
pop edi
loc_6adf6c:
pop esi
pop ebp
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
