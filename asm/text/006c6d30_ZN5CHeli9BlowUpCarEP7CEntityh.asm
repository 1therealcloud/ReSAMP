.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _Z24GetCurrentAtomicObjectCBP8RwObjectPv:near
extern _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh:near
extern _ZN11CAutomobile13SetDoorDamageE6eDoorsb:near
extern _ZN11CAutomobile15SetBumperDamageE7ePanelsb:near
extern _ZN11CAutomobile20SpawnFlyingComponentEij:near
extern _ZN12CFireManager9StartFireEP7CEntityS1_fhja:near
extern _ZN14CDamageManager17FuckCarCompletelyEb:near
extern _ZN18CVisibilityPlugins25SetClumpForAllAtomicsFlagEP7RpClumpi:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN7CCamera8CamShakeEffff:near
extern _ZN7CDarkel26RegisterCarBlownUpByPlayerEP8CVehiclei:near
extern _ZN8CCarCtrl19NumAmbulancesOnDutyE:byte
extern _ZN8CCarCtrl19NumFireTrucksOnDutyE:byte
extern _ZN8CVehicle17KillPedsInVehicleEv:near
extern _ZN8CVehicle22ChangeLawEnforcerStateEh:near
extern _rand:near
extern gFireManager:byte
extern unk_85862c:byte
extern unk_b7cb8c:byte
extern unk_b7ced8:byte
extern unk_b7cee0:byte
public _ZN5CHeli9BlowUpCarEP7CEntityh
public loc_6c6d7a
public loc_6c6d9d
public loc_6c6dec
public loc_6c6dfa
public loc_6c6e1a
public loc_6c6eeb
public loc_6c6f17
public loc_6c6f20
public loc_6c6f25
public loc_6c6f28
public loc_6c6f98
public loc_6c6fb0
public loc_6c6ff7
public loc_6c6ffa
public loc_6c700c
public loc_6c7018
public loc_6c701b
public loc_6c702b
public loc_6c7045
.text segment byte public use32 'CODE'
_ZN5CHeli9BlowUpCarEP7CEntityh:
push ebx
push esi
mov esi, ecx
test byte ptr [esi + 042Ah], 020h
push edi
je near ptr loc_6c7045
test byte ptr [esi + 036h], 0F8h
je short loc_6c6d7a
mov al, byte ptr [esi + 03BAh]
mov cl, 03Ah
db 03Ah,0C1h ; cmp al, cl
je short loc_6c6d7a
mov ax, word ptr [esi + 022h]
cmp ax, 01D1h
je short loc_6c6d7a
cmp ax, 01F5h
je short loc_6c6d7a
mov byte ptr [esi + 03BAh], cl
mov dword ptr [esi + 04C0h], 0
pop edi
pop esi
pop ebx
ret 8
loc_6c6d7a:
push -1
call near ptr _Z13FindPlayerPedi
mov edi, dword ptr [esp + 014h]
add esp, 4
xor ebx, ebx
cmp edi, eax
je short loc_6c6d9d
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp edi, eax
jne short loc_6c6dec
loc_6c6d9d:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
add dword ptr [eax + unk_b7ced8], 014h
fld dword ptr [eax + unk_b7cee0]
fadd dword ptr ds:[unk_85862c]
fstp dword ptr [eax + unk_b7cee0]
call near ptr _rand
cdq
mov ecx, 01770h
idiv ecx
push ecx
add edx, 0FA0h
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fstp dword ptr [esp]
push 07Dh
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_6c6dec:
cmp word ptr [esi + 022h], 01E8h
jne short loc_6c6dfa
mov byte ptr ds:[unk_b7cb8c], bl
loc_6c6dfa:
mov al, byte ptr [esi + 036h]
test al, 0F8h
jne short loc_6c6e1a
and dword ptr [esi + 01Ch], 0FFFFFF7Eh
mov dword ptr [esi + 04Ch], ebx
mov dword ptr [esi + 048h], ebx
mov dword ptr [esi + 044h], ebx
mov dword ptr [esi + 058h], ebx
mov dword ptr [esi + 054h], ebx
mov dword ptr [esi + 050h], ebx
loc_6c6e1a:
and al, 7
or al, 028h
mov byte ptr [esi + 036h], al
or dword ptr [esi + 040h], 020000000h
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push 04000h
push eax
mov dword ptr [esi + 04D8h], edx
call near ptr _ZN18CVisibilityPlugins25SetClumpForAllAtomicsFlagEP7RpClumpi
add esp, 8
push ebx
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager17FuckCarCompletelyEb
mov ax, word ptr [esi + 022h]
cmp ax, 01D1h
je near ptr loc_6c6eeb
cmp ax, 01F5h
je near ptr loc_6c6eeb
push ebx
push 5
mov ecx, esi
call near ptr _ZN11CAutomobile15SetBumperDamageE7ePanelsb
push ebx
push 6
mov ecx, esi
call near ptr _ZN11CAutomobile15SetBumperDamageE7ePanelsb
push ebx
push ebx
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
push 1
push 5
mov ecx, esi
call near ptr _ZN11CAutomobile20SpawnFlyingComponentEij
mov edx, dword ptr [esi + 065Ch]
lea ecx, [esp + 010h]
push ecx
push offset _Z24GetCurrentAtomicObjectCBP8RwObjectPv
push edx
mov dword ptr [esp + 01Ch], ebx
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
mov eax, dword ptr [esp + 01Ch]
add esp, 0Ch
cmp eax, ebx
je short loc_6c6eeb
mov byte ptr [eax + 2], bl
loc_6c6eeb:
mov dl, byte ptr [esi + 04A8h]
mov eax, dword ptr [esi + 014h]
and dl, 0F8h
cmp eax, ebx
mov byte ptr [esi + 04A8h], dl
mov dword ptr [esi + 04C0h], ebx
mov word ptr [esi + 04DEh], bx
lea edx, [eax + 030h]
jne short loc_6c6f20
lea edx, [esi + 4]
lea ecx, [esi + 4]
loc_6c6f17:
cmp eax, ebx
je short loc_6c6f25
add eax, 030h
jmp short loc_6c6f28
loc_6c6f20:
lea ecx, [eax + 030h]
jmp short loc_6c6f17
loc_6c6f25:
lea eax, [esi + 4]
loc_6c6f28:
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
mov al, byte ptr [esi + 04A8h]
mov dl, byte ptr [esi + 0428h]
mov cl, byte ptr [esi + 042Dh]
and dl, 0AFh
and al, 0E7h
mov byte ptr [esi + 04A8h], al
mov al, dl
mov byte ptr [esi + 0428h], dl
mov dl, byte ptr [esi + 0868h]
and cl, 07Fh
and dl, 0FEh
test al, 2
mov byte ptr [esi + 042Dh], cl
mov byte ptr [esi + 0868h], dl
je short loc_6c6f98
and al, 0FDh
mov byte ptr [esi + 0428h], al
dec dword ptr ds:[_ZN8CCarCtrl19NumAmbulancesOnDutyE]
loc_6c6f98:
mov al, byte ptr [esi + 0428h]
test al, 4
je short loc_6c6fb0
and al, 0FBh
mov byte ptr [esi + 0428h], al
dec dword ptr ds:[_ZN8CCarCtrl19NumFireTrucksOnDutyE]
loc_6c6fb0:
push ebx
mov ecx, esi
call near ptr _ZN8CVehicle22ChangeLawEnforcerStateEh
push ebx
push 01B58h
push 1
push 03F4CCCCDh
push edi
push esi
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager9StartFireEP7CEntityS1_fhja
push ebx
push esi
call near ptr _ZN7CDarkel26RegisterCarBlownUpByPlayerEP8CVehiclei
mov ax, word ptr [esi + 022h]
add esp, 8
cmp ax, 01D1h
je short loc_6c700c
cmp ax, 01F5h
je short loc_6c700c
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_6c6ff7
add eax, 030h
jmp short loc_6c6ffa
loc_6c6ff7:
lea eax, [esi + 4]
loc_6c6ffa:
push ebx
push 0BF800000h
push 1
push ebx
sub esp, 0Ch
mov ecx, esp
push 7
jmp short loc_6c702b
loc_6c700c:
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_6c7018
add eax, 030h
jmp short loc_6c701b
loc_6c7018:
lea eax, [esi + 4]
loc_6c701b:
push ebx
push 0BF800000h
push 1
push ebx
sub esp, 0Ch
mov ecx, esp
push 0Ch
loc_6c702b:
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push edi
mov dword ptr [ecx + 4], edx
push esi
mov dword ptr [ecx + 8], eax
call near ptr _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh
add esp, 028h
loc_6c7045:
pop edi
pop esi
pop ebx
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
