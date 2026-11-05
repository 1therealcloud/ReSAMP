.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh:near
extern _ZN18CVisibilityPlugins25SetClumpForAllAtomicsFlagEP7RpClumpi:near
extern _ZN7CCamera8CamShakeEffff:near
extern _ZN7CDarkel26RegisterCarBlownUpByPlayerEP8CVehiclei:near
extern _ZN8CVehicle17KillPedsInVehicleEv:near
extern _ZN8CVehicle22ChangeLawEnforcerStateEh:near
extern unk_859020:byte
public _ZN5CBike9BlowUpCarEP7CEntityh
public loc_6bea76
public loc_6bea7f
public loc_6bea84
public loc_6bea87
public loc_6beada
public loc_6beadd
public loc_6beb18
.text segment byte public use32 'CODE'
_ZN5CBike9BlowUpCarEP7CEntityh:
push esi
mov esi, ecx
test byte ptr [esi + 042Ah], 020h
je near ptr loc_6beb18
fld dword ptr [esi + 04Ch]
mov al, byte ptr [esi + 036h]
mov edx, dword ptr [esi + 040h]
fadd dword ptr ds:[unk_859020]
mov ecx, dword ptr [esi + 018h]
and al, 7
or al, 028h
fstp dword ptr [esi + 04Ch]
or edx, 020000000h
push 04000h
push ecx
mov byte ptr [esi + 036h], al
mov dword ptr [esi + 040h], edx
call near ptr _ZN18CVisibilityPlugins25SetClumpForAllAtomicsFlagEP7RpClumpi
mov eax, dword ptr [esi + 014h]
add esp, 8
test eax, eax
mov dword ptr [esi + 04C0h], 0
mov word ptr [esi + 04DEh], 0
lea edx, [eax + 030h]
jne short loc_6bea7f
lea edx, [esi + 4]
lea ecx, [esi + 4]
loc_6bea76:
test eax, eax
je short loc_6bea84
add eax, 030h
jmp short loc_6bea87
loc_6bea7f:
lea ecx, [eax + 030h]
jmp short loc_6bea76
loc_6bea84:
lea eax, [esi + 4]
loc_6bea87:
mov edx, dword ptr [edx + 8]
mov ecx, dword ptr [ecx + 4]
push edx
mov edx, dword ptr [eax]
push ecx
push edx
push 03ECCCCCDh
mov ecx, offset TheCamera
call near ptr _ZN7CCamera8CamShakeEffff
mov ecx, esi
call near ptr _ZN8CVehicle17KillPedsInVehicleEv
mov cl, byte ptr [esi + 04A8h]
mov al, byte ptr [esi + 0428h]
and cl, 0E7h
mov byte ptr [esi + 04A8h], cl
and al, 0AFh
push 0
mov ecx, esi
mov byte ptr [esi + 0428h], al
call near ptr _ZN8CVehicle22ChangeLawEnforcerStateEh
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6beada
add eax, 030h
jmp short loc_6beadd
loc_6beada:
lea eax, [esi + 4]
loc_6beadd:
mov ecx, dword ptr [esp + 0Ch]
push ecx
mov ecx, dword ptr [eax]
push 0BF800000h
push 1
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 024h]
push 4
push ecx
push esi
mov dword ptr [edx + 8], eax
call near ptr _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh
push 0
push esi
call near ptr _ZN7CDarkel26RegisterCarBlownUpByPlayerEP8CVehiclei
add esp, 030h
loc_6beb18:
pop esi
ret 8
db 090h,090h,090h,090h
.text ends
end
