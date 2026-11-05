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
extern unk_b7ced8:byte
extern unk_b7cee0:byte
public _ZN6CPlane9BlowUpCarEP7CEntityh
public loc_6ccd34
public loc_6ccd57
public loc_6ccda6
public loc_6ccdc5
public loc_6ccdd5
public loc_6ccde5
public loc_6ccdf5
public loc_6cce05
public loc_6cce15
public loc_6cce25
public loc_6cce35
public loc_6cce45
public loc_6cce5e
public loc_6ccf2a
public loc_6ccf56
public loc_6ccf5f
public loc_6ccf64
public loc_6ccf67
public loc_6ccfdd
public loc_6ccff5
public loc_6cd034
public loc_6cd037
public loc_6cd049
public loc_6cd052
public loc_6cd055
public loc_6cd065
public loc_6cd07f
.text segment byte public use32 'CODE'
_ZN6CPlane9BlowUpCarEP7CEntityh:
push ebx
push ebp
push esi
mov esi, ecx
test byte ptr [esi + 042Ah], 020h
push edi
je near ptr loc_6cd07f
test byte ptr [esi + 036h], 0F8h
je short loc_6ccd34
mov cl, byte ptr [esi + 03BAh]
mov al, 039h
db 03Ah,0C8h ; cmp cl, al
je short loc_6ccd34
cmp word ptr [esi + 022h], 01D0h
je short loc_6ccd34
mov byte ptr [esi + 03BAh], al
mov dword ptr [esi + 04C0h], 0
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_6ccd34:
push -1
call near ptr _Z13FindPlayerPedi
mov ebp, dword ptr [esp + 018h]
add esp, 4
xor ebx, ebx
cmp ebp, eax
je short loc_6ccd57
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp ebp, eax
jne short loc_6ccda6
loc_6ccd57:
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
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
fstp dword ptr [esp]
push 07Dh
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_6ccda6:
test byte ptr [esi + 036h], 0F8h
mov edi, 2
jne near ptr loc_6cce5e
mov eax, dword ptr [esi + 0460h]
cmp eax, ebx
je short loc_6ccdc5
or dword ptr [eax + 0474h], edi
loc_6ccdc5:
mov eax, dword ptr [esi + 0464h]
cmp eax, ebx
je short loc_6ccdd5
or dword ptr [eax + 0474h], edi
loc_6ccdd5:
mov eax, dword ptr [esi + 0468h]
cmp eax, ebx
je short loc_6ccde5
or dword ptr [eax + 0474h], edi
loc_6ccde5:
mov eax, dword ptr [esi + 046Ch]
cmp eax, ebx
je short loc_6ccdf5
or dword ptr [eax + 0474h], edi
loc_6ccdf5:
mov eax, dword ptr [esi + 0470h]
cmp eax, ebx
je short loc_6cce05
or dword ptr [eax + 0474h], edi
loc_6cce05:
mov eax, dword ptr [esi + 0474h]
cmp eax, ebx
je short loc_6cce15
or dword ptr [eax + 0474h], edi
loc_6cce15:
mov eax, dword ptr [esi + 0478h]
cmp eax, ebx
je short loc_6cce25
or dword ptr [eax + 0474h], edi
loc_6cce25:
mov eax, dword ptr [esi + 047Ch]
cmp eax, ebx
je short loc_6cce35
or dword ptr [eax + 0474h], edi
loc_6cce35:
mov eax, dword ptr [esi + 0480h]
cmp eax, ebx
je short loc_6cce45
or dword ptr [eax + 0474h], edi
loc_6cce45:
and dword ptr [esi + 01Ch], 0FFFFFF7Eh
mov dword ptr [esi + 04Ch], ebx
mov dword ptr [esi + 048h], ebx
mov dword ptr [esi + 044h], ebx
mov dword ptr [esi + 058h], ebx
mov dword ptr [esi + 054h], ebx
mov dword ptr [esi + 050h], ebx
loc_6cce5e:
mov dl, byte ptr [esi + 036h]
mov ecx, dword ptr [esi + 018h]
and dl, 7
or dl, 028h
mov byte ptr [esi + 036h], dl
or dword ptr [esi + 040h], 020000000h
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push 04000h
push ecx
mov dword ptr [esi + 04D8h], eax
call near ptr _ZN18CVisibilityPlugins25SetClumpForAllAtomicsFlagEP7RpClumpi
add esp, 8
push ebx
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager17FuckCarCompletelyEb
cmp word ptr [esi + 022h], 01D0h
je near ptr loc_6ccf2a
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
push edi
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
mov eax, dword ptr [esi + 065Ch]
cmp eax, ebx
je short loc_6ccf2a
lea edx, [esp + 014h]
push edx
push offset _Z24GetCurrentAtomicObjectCBP8RwObjectPv
push eax
mov dword ptr [esp + 020h], ebx
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
mov eax, dword ptr [esp + 020h]
add esp, 0Ch
cmp eax, ebx
je short loc_6ccf2a
mov byte ptr [eax + 2], bl
loc_6ccf2a:
mov dl, byte ptr [esi + 04A8h]
mov eax, dword ptr [esi + 014h]
and dl, 0F8h
cmp eax, ebx
mov byte ptr [esi + 04A8h], dl
mov dword ptr [esi + 04C0h], ebx
mov word ptr [esi + 04DEh], bx
lea edx, [eax + 030h]
jne short loc_6ccf5f
lea edx, [esi + 4]
lea ecx, [esi + 4]
loc_6ccf56:
cmp eax, ebx
je short loc_6ccf64
add eax, 030h
jmp short loc_6ccf67
loc_6ccf5f:
lea ecx, [eax + 030h]
jmp short loc_6ccf56
loc_6ccf64:
lea eax, [esi + 4]
loc_6ccf67:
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
mov byte ptr [esi + 0A00h], bl
mov byte ptr [esi + 042Dh], cl
mov byte ptr [esi + 0868h], dl
je short loc_6ccfdd
and al, 0FDh
mov byte ptr [esi + 0428h], al
dec dword ptr ds:[_ZN8CCarCtrl19NumAmbulancesOnDutyE]
loc_6ccfdd:
mov al, byte ptr [esi + 0428h]
test al, 4
je short loc_6ccff5
and al, 0FBh
mov byte ptr [esi + 0428h], al
dec dword ptr ds:[_ZN8CCarCtrl19NumFireTrucksOnDutyE]
loc_6ccff5:
push ebx
mov ecx, esi
call near ptr _ZN8CVehicle22ChangeLawEnforcerStateEh
push ebx
push 01B58h
push 1
push 03F4CCCCDh
push ebp
push esi
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager9StartFireEP7CEntityS1_fhja
push ebx
push esi
call near ptr _ZN7CDarkel26RegisterCarBlownUpByPlayerEP8CVehiclei
mov eax, dword ptr [esi + 014h]
add esp, 8
cmp word ptr [esi + 022h], 01D0h
jne short loc_6cd049
cmp eax, ebx
je short loc_6cd034
add eax, 030h
jmp short loc_6cd037
loc_6cd034:
lea eax, [esi + 4]
loc_6cd037:
push ebx
push 0BF800000h
push 1
push ebx
sub esp, 0Ch
mov ecx, esp
push 0Ch
jmp short loc_6cd065
loc_6cd049:
cmp eax, ebx
je short loc_6cd052
add eax, 030h
jmp short loc_6cd055
loc_6cd052:
lea eax, [esi + 4]
loc_6cd055:
push ebx
push 0BF800000h
push 1
push ebx
sub esp, 0Ch
mov ecx, esp
push 7
loc_6cd065:
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push ebp
mov dword ptr [ecx + 4], edx
push esi
mov dword ptr [ecx + 8], eax
call near ptr _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh
add esp, 028h
loc_6cd07f:
pop edi
pop esi
pop ebp
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
