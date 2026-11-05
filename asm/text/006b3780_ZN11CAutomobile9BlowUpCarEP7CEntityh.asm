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
extern _ZN7CEntity11GetColModelEv:near
extern _ZN8CCarCtrl19NumAmbulancesOnDutyE:byte
extern _ZN8CCarCtrl19NumFireTrucksOnDutyE:byte
extern _ZN8CVehicle17KillPedsInVehicleEv:near
extern _ZN8CVehicle22ChangeLawEnforcerStateEh:near
extern _ZN8CVehicle24KillPedsGettingInVehicleEv:near
extern _rand:near
extern gFireManager:byte
extern unk_85862c:byte
extern unk_858b8c:byte
extern unk_858c7c:byte
extern unk_859020:byte
extern unk_b7cb8c:byte
extern unk_b7ced8:byte
extern unk_b7cee0:byte
public _ZN11CAutomobile9BlowUpCarEP7CEntityh
public loc_6b37b9
public loc_6b3808
public loc_6b3816
public loc_6b38f7
public loc_6b3923
public loc_6b392c
public loc_6b3931
public loc_6b3934
public loc_6b39ab
public loc_6b39c3
public loc_6b39fb
public loc_6b3a26
public loc_6b3a2e
public loc_6b3b69
public loc_6b3b7d
public loc_6b3b9b
.text segment byte public use32 'CODE'
_ZN11CAutomobile9BlowUpCarEP7CEntityh:
sub esp, 024h
push ebx
push ebp
push esi
mov esi, ecx
test byte ptr [esi + 042Ah], 020h
push edi
je near ptr loc_6b3b9b
push -1
call near ptr _Z13FindPlayerPedi
mov ebp, dword ptr [esp + 03Ch]
add esp, 4
xor ebx, ebx
cmp ebp, eax
je short loc_6b37b9
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp ebp, eax
jne short loc_6b3808
loc_6b37b9:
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
mov dword ptr [esp + 03Ch], edx
fild dword ptr [esp + 03Ch]
fstp dword ptr [esp]
push 07Dh
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_6b3808:
cmp word ptr [esi + 022h], 01E8h
jne short loc_6b3816
mov byte ptr ds:[unk_b7cb8c], bl
loc_6b3816:
mov dl, byte ptr [esi + 036h]
fld dword ptr [esi + 04Ch]
fadd dword ptr ds:[unk_859020]
mov ecx, dword ptr [esi + 018h]
and dl, 7
or dl, 028h
mov byte ptr [esi + 036h], dl
fstp dword ptr [esi + 04Ch]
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
mov ax, word ptr [esi + 022h]
cmp ax, 0234h
je near ptr loc_6b38f7
cmp ax, 01B9h
je near ptr loc_6b38f7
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
mov eax, dword ptr [esi + 065Ch]
lea edx, [esp + 038h]
push edx
push offset _Z24GetCurrentAtomicObjectCBP8RwObjectPv
push eax
mov dword ptr [esp + 044h], ebx
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
mov eax, dword ptr [esp + 044h]
add esp, 0Ch
cmp eax, ebx
je short loc_6b38f7
mov byte ptr [eax + 2], bl
loc_6b38f7:
mov dl, byte ptr [esi + 04A8h]
mov eax, dword ptr [esi + 014h]
and dl, 0F8h
cmp eax, ebx
mov byte ptr [esi + 04A8h], dl
mov dword ptr [esi + 04C0h], ebx
mov word ptr [esi + 04DEh], bx
lea edx, [eax + 030h]
jne short loc_6b392c
lea edx, [esi + 4]
lea ecx, [esi + 4]
loc_6b3923:
cmp eax, ebx
je short loc_6b3931
add eax, 030h
jmp short loc_6b3934
loc_6b392c:
lea ecx, [eax + 030h]
jmp short loc_6b3923
loc_6b3931:
lea eax, [esi + 4]
loc_6b3934:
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
mov ecx, esi
call near ptr _ZN8CVehicle24KillPedsGettingInVehicleEv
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
je short loc_6b39ab
and al, 0FDh
mov byte ptr [esi + 0428h], al
dec dword ptr ds:[_ZN8CCarCtrl19NumAmbulancesOnDutyE]
loc_6b39ab:
mov al, byte ptr [esi + 0428h]
test al, 4
je short loc_6b39c3
and al, 0FBh
mov byte ptr [esi + 0428h], al
dec dword ptr ds:[_ZN8CCarCtrl19NumFireTrucksOnDutyE]
loc_6b39c3:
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
mov edi, dword ptr [esi + 014h]
add esp, 8
cmp edi, ebx
lea eax, [edi + 030h]
jne short loc_6b39fb
lea eax, [esi + 4]
loc_6b39fb:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esi + 0594h]
cmp eax, ebx
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 038h], 03DCCCCCDh
je short loc_6b3a26
cmp eax, 2
jne short loc_6b3a2e
loc_6b3a26:
mov dword ptr [esp + 038h], 03F400000h
loc_6b3a2e:
fld dword ptr [esp + 038h]
fchs
fst dword ptr [esp + 018h]
fstp dword ptr [esp + 010h]
call near ptr _rand
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
mov ecx, esi
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [esp + 014h]
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 018h]
fsub dword ptr [esp + 010h]
fmul dword ptr [esp + 014h]
fadd dword ptr [esp + 010h]
mov dword ptr [esp + 010h], ecx
fmul dword ptr [eax + 0Ch]
fld st(0)
fmul dword ptr [edi]
fld st(1)
fmul dword ptr [edi + 4]
fstp dword ptr [esp + 02Ch]
fxch st(1)
fmul dword ptr [edi + 8]
mov edi, dword ptr [esi + 014h]
fstp dword ptr [esp + 030h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
call near ptr _rand
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
mov ecx, esi
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [esp + 018h]
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 010h]
fmul dword ptr [esp + 018h]
fadd dword ptr [esp + 010h]
fmul dword ptr [eax + 010h]
fld st(0)
fmul dword ptr [edi + 010h]
fld st(1)
fmul dword ptr [edi + 014h]
fstp dword ptr [esp + 02Ch]
fxch st(1)
fmul dword ptr [edi + 018h]
fstp dword ptr [esp + 030h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
call near ptr _rand
mov dword ptr [esp + 038h], eax
fild dword ptr [esp + 038h]
mov ecx, esi
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [esp + 038h]
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 024h]
fld dword ptr [esp + 038h]
fadd dword ptr ds:[unk_858b8c]
fmul dword ptr [eax + 014h]
mov ax, word ptr [esi + 022h]
fsubp st(1), st(0)
cmp ax, 0234h
fstp dword ptr [esp + 024h]
je short loc_6b3b69
cmp ax, 01B9h
je short loc_6b3b69
mov edx, dword ptr [esp + 03Ch]
push edx
push 0BF800000h
push 1
push ebx
sub esp, 0Ch
mov eax, esp
push 4
jmp short loc_6b3b7d
loc_6b3b69:
mov edx, dword ptr [esp + 03Ch]
push edx
push 0BF800000h
push 1
push ebx
sub esp, 0Ch
mov eax, esp
push 5
loc_6b3b7d:
mov ecx, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 040h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 044h]
push ebp
mov dword ptr [eax + 4], edx
push esi
mov dword ptr [eax + 8], ecx
call near ptr _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh
add esp, 028h
loc_6b3b9b:
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
