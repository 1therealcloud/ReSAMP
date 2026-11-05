.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _Z24GetCurrentAtomicObjectCBP8RwObjectPv:near
extern _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh:near
extern _ZN11CAutomobile13SetDoorDamageE6eDoorsb:near
extern _ZN11CAutomobile15SetBumperDamageE7ePanelsb:near
extern _ZN11CAutomobile20SpawnFlyingComponentEij:near
extern _ZN12CFireManager9StartFireEP7CEntityS1_fhja:near
extern _ZN14CDamageManager17FuckCarCompletelyEb:near
extern _ZN18CVisibilityPlugins25SetClumpForAllAtomicsFlagEP7RpClumpi:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CCamera8CamShakeEffff:near
extern _ZN7CDarkel26RegisterCarBlownUpByPlayerEP8CVehiclei:near
extern _ZN8CCarCtrl19NumAmbulancesOnDutyE:byte
extern _ZN8CCarCtrl19NumFireTrucksOnDutyE:byte
extern _ZN8CVehicle17KillPedsInVehicleEv:near
extern _ZN8CVehicle22ChangeLawEnforcerStateEh:near
extern gFireManager:byte
extern unk_859020:byte
extern unk_b7cb8c:byte
public _ZN11CAutomobile25BlowUpCarCutSceneNoExtrasEbbbb
public loc_6b3bed
public loc_6b3bf9
public loc_6b3c08
public loc_6b3c1c
public loc_6b3c5a
public loc_6b3c5c
public loc_6b3cd0
public loc_6b3d05
public loc_6b3d3f
public loc_6b3d48
public loc_6b3d4d
public loc_6b3d50
public loc_6b3d6a
public loc_6b3dbe
public loc_6b3dd6
public loc_6b3e19
public loc_6b3e1c
public loc_6b3e4c
public loc_6b3e54
public loc_6b3e5c
.text segment byte public use32 'CODE'
_ZN11CAutomobile25BlowUpCarCutSceneNoExtrasEbbbb:
push ebx
push esi
mov esi, ecx
test byte ptr [esi + 042Ah], 020h
db 0Fh,084h,08Bh,02h,00h,00h ; je 0x6b3e4c
cmp dword ptr [esi + 0594h], 4
db 075h,02Fh ; jne 0x6b3bf9
test byte ptr [esi + 036h], 0F8h
db 074h,029h ; je 0x6b3bf9
movsx eax, byte ptr [esi + 03BAh]
add eax, -016h
cmp eax, 029h
db 077h,01Ah ; ja 0x6b3bf9
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6b3e5c]
dd offset loc_6b3e5c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6b3e54]
dd offset loc_6b3e54
loc_6b3bed:
mov byte ptr [esi + 03BAh], 039h
pop esi
pop ebx
ret 010h
loc_6b3bf9:
cmp word ptr [esi + 022h], 01E8h
jne short loc_6b3c08
mov byte ptr ds:[unk_b7cb8c], 0
loc_6b3c08:
mov bl, byte ptr [esp + 014h]
test bl, bl
jne short loc_6b3c1c
fld dword ptr [esi + 04Ch]
fadd dword ptr ds:[unk_859020]
fstp dword ptr [esi + 04Ch]
loc_6b3c1c:
mov cl, byte ptr [esi + 036h]
mov eax, dword ptr [esi + 018h]
and cl, 7
or cl, 028h
mov byte ptr [esi + 036h], cl
or dword ptr [esi + 040h], 020000000h
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push 04000h
push eax
mov dword ptr [esi + 04D8h], edx
call near ptr _ZN18CVisibilityPlugins25SetClumpForAllAtomicsFlagEP7RpClumpi
add esp, 8
test bl, bl
lea ecx, [esi + 05A0h]
je short loc_6b3c5a
push 1
jmp short loc_6b3c5c
loc_6b3c5a:
push 0
loc_6b3c5c:
call near ptr _ZN14CDamageManager17FuckCarCompletelyEb
cmp word ptr [esi + 022h], 01B9h
je near ptr loc_6b3d05
mov ebx, dword ptr [esp + 010h]
push ebx
push 5
mov ecx, esi
call near ptr _ZN11CAutomobile15SetBumperDamageE7ePanelsb
push ebx
push 6
mov ecx, esi
call near ptr _ZN11CAutomobile15SetBumperDamageE7ePanelsb
push ebx
push 0
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
push ebx
push 1
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
push ebx
push 2
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
push ebx
push 3
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
push ebx
push 4
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
push ebx
push 5
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
test bl, bl
jne short loc_6b3cd0
push 1
push 5
mov ecx, esi
call near ptr _ZN11CAutomobile20SpawnFlyingComponentEij
loc_6b3cd0:
mov al, byte ptr [esp + 014h]
test al, al
mov dword ptr [esp + 010h], 0
jne short loc_6b3d05
mov edx, dword ptr [esi + 065Ch]
lea ecx, [esp + 010h]
push ecx
push offset _Z24GetCurrentAtomicObjectCBP8RwObjectPv
push edx
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
mov eax, dword ptr [esp + 01Ch]
add esp, 0Ch
test eax, eax
je short loc_6b3d05
mov byte ptr [eax + 2], 0
loc_6b3d05:
mov cl, byte ptr [esi + 04A8h]
mov al, byte ptr [esp + 0Ch]
and cl, 0F8h
test al, al
mov dword ptr [esi + 04C0h], 0
mov word ptr [esi + 04DEh], 0
mov byte ptr [esi + 04A8h], cl
jne short loc_6b3d6a
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_6b3d48
lea edx, [esi + 4]
lea ecx, [esi + 4]
loc_6b3d3f:
test eax, eax
je short loc_6b3d4d
add eax, 030h
jmp short loc_6b3d50
loc_6b3d48:
lea ecx, [eax + 030h]
jmp short loc_6b3d3f
loc_6b3d4d:
lea eax, [esi + 4]
loc_6b3d50:
mov edx, dword ptr [edx + 8]
mov ecx, dword ptr [ecx + 4]
push edx
mov edx, dword ptr [eax]
push ecx
push edx
push 03ECCCCCDh
mov ecx, offset TheCamera
call near ptr _ZN7CCamera8CamShakeEffff
loc_6b3d6a:
mov ecx, esi
call near ptr _ZN8CVehicle17KillPedsInVehicleEv
mov al, byte ptr [esi + 0428h]
mov cl, byte ptr [esi + 04A8h]
mov bl, byte ptr [esi + 042Dh]
mov dl, byte ptr [esi + 0868h]
and al, 0AFh
and cl, 0E7h
and bl, 07Fh
and dl, 0FEh
test al, 2
mov byte ptr [esi + 04A8h], cl
mov byte ptr [esi + 0428h], al
mov byte ptr [esi + 042Dh], bl
mov byte ptr [esi + 0868h], dl
je short loc_6b3dbe
and al, 0FDh
mov byte ptr [esi + 0428h], al
dec dword ptr ds:[_ZN8CCarCtrl19NumAmbulancesOnDutyE]
loc_6b3dbe:
mov al, byte ptr [esi + 0428h]
test al, 4
je short loc_6b3dd6
and al, 0FBh
mov byte ptr [esi + 0428h], al
dec dword ptr ds:[_ZN8CCarCtrl19NumFireTrucksOnDutyE]
loc_6b3dd6:
push 0
mov ecx, esi
call near ptr _ZN8CVehicle22ChangeLawEnforcerStateEh
mov al, byte ptr [esp + 014h]
test al, al
jne short loc_6b3e4c
push 0
push esi
call near ptr _ZN7CDarkel26RegisterCarBlownUpByPlayerEP8CVehiclei
add esp, 8
push 0
push 01B58h
push 1
push 03F4CCCCDh
push 0
push esi
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager9StartFireEP7CEntityS1_fhja
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6b3e19
add eax, 030h
jmp short loc_6b3e1c
loc_6b3e19:
lea eax, [esi + 4]
loc_6b3e1c:
mov ecx, dword ptr [esp + 018h]
push 0
push 0BF800000h
push ecx
mov ecx, dword ptr [eax]
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push 1
mov dword ptr [edx + 4], ecx
push 0
push esi
mov dword ptr [edx + 8], eax
call near ptr _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh
add esp, 028h
loc_6b3e4c:
pop esi
pop ebx
ret 010h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6b3e54:
dd offset loc_6b3bed
dd offset loc_6b3bf9
loc_6b3e5c:
db 00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,00h,00h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,00h,01h,01h,00h,00h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
