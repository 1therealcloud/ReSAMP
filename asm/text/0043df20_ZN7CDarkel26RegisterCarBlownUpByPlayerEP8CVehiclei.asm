.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN7CDarkel11KillsNeededE:byte
extern _ZN7CDarkel15RegisteredKillsE:byte
extern _ZN7CDarkel34ThisVehicleShouldBeKilledForFrenzyEPK8CVehicle:near
extern _ZN7CDarkel6StatusE:byte
extern _ZNK8CVehicle20GetVehicleAppearanceEv:near
extern _ZNK8CVehicle23IsLawEnforcementVehicleEv:near
public _ZN7CDarkel26RegisterCarBlownUpByPlayerEP8CVehiclei
public loc_43df50
public loc_43df77
public loc_43df80
public loc_43df89
public loc_43df90
public loc_43df98
public loc_43dfaa
public loc_43dfc8
public loc_43dfe9
public loc_43dffe
public loc_43e000
.text segment byte public use32 'CODE'
_ZN7CDarkel26RegisterCarBlownUpByPlayerEP8CVehiclei:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _ZN7CDarkel34ThisVehicleShouldBeKilledForFrenzyEPK8CVehicle
add esp, 4
test al, al
je short loc_43df50
mov eax, dword ptr ds:[_ZN7CDarkel11KillsNeededE]
push 03F800000h
push 0
dec eax
push 02Bh
mov ecx, offset AudioEngine
mov dword ptr ds:[_ZN7CDarkel11KillsNeededE], eax
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
loc_43df50:
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [esp + 0Ch]
lea eax, [ecx + eax*2]
inc word ptr [eax*2 + _ZN7CDarkel15RegisteredKillsE]
mov ecx, esi
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
dec eax
cmp eax, 4
db 077h,028h ; ja 0x43df98
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x43e000]
dd offset loc_43e000
loc_43df77:
push 03F800000h
push 07Bh
jmp short loc_43df90
loc_43df80:
push 03F800000h
push 07Ah
jmp short loc_43df90
loc_43df89:
push 03F800000h
push 07Ch
loc_43df90:
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_43df98:
mov ax, word ptr ds:[_ZN7CDarkel6StatusE]
db 066h,03Dh,01h,00h ; cmp ax, 1
je short loc_43dfaa
db 066h,03Dh,04h,00h ; cmp ax, 4
jne short loc_43dffe
loc_43dfaa:
cmp word ptr [esi + 022h], 01B0h
jne short loc_43dfc8
pop esi
mov dword ptr [esp + 8], 03F800000h
mov dword ptr [esp + 4], 0D1h
jmp near ptr _ZN6CStats13IncrementStatEtf
loc_43dfc8:
mov ecx, esi
call near ptr _ZNK8CVehicle23IsLawEnforcementVehicleEv
test al, al
pop esi
je short loc_43dfe9
mov dword ptr [esp + 8], 03F800000h
mov dword ptr [esp + 4], 0D0h
jmp near ptr _ZN6CStats13IncrementStatEtf
loc_43dfe9:
mov dword ptr [esp + 8], 03F800000h
mov dword ptr [esp + 4], 0CFh
jmp near ptr _ZN6CStats13IncrementStatEtf
loc_43dffe:
pop esi
ret
loc_43e000:
dd offset loc_43df80
dd offset loc_43df80
dd offset loc_43df89
dd offset loc_43df77
dd offset loc_43df89
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
