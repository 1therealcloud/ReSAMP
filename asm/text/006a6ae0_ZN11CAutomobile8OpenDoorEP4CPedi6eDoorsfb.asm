.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z19GetEventGlobalGroupv:near
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN14CDamageManager13SetDoorStatusE6eDoorsj:near
extern _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector:near
extern _ZN16CEventSoundQuietD2Ev:near
extern _ZN17CVehicleModelInfo15SetAtomicFlagCBEP8RwObjectPv:near
extern _ZN17CVehicleModelInfo17ClearAtomicFlagCBEP8RwObjectPv:near
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEif:near
extern _ZN5CDoor4OpenEf:near
extern _ZN7CMatrix9SetRotateEfff:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK14CDamageManager13GetDoorStatusE6eDoors:near
extern _ZNK5CDoor8IsClosedEv:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _eh_handler_6a6ae0:near
extern fZero:byte
public _ZN11CAutomobile8OpenDoorEP4CPedi6eDoorsfb
public loc_6a6b9f
public loc_6a6c62
public loc_6a6c93
public loc_6a6ca2
public loc_6a6ca8
public loc_6a6d08
public loc_6a6d2c
public loc_6a6da1
.text segment byte public use32 'CODE'
_ZN11CAutomobile8OpenDoorEP4CPedi6eDoorsfb:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6a6ae0
push eax
mov eax, dword ptr [esp + 014h]
mov dword ptr fs:[0], esp
sub esp, 098h
push edi
mov edi, ecx
mov eax, dword ptr [edi + eax*4 + 0648h]
test eax, eax
je near ptr loc_6a6da1
push ebx
push ebp
push esi
push 0
add eax, 010h
push eax
lea ecx, [esp + 03Ch]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
mov ecx, dword ptr [esp + 064h]
mov esi, dword ptr [esp + 0C0h]
mov edx, dword ptr [esp + 068h]
mov eax, dword ptr [esp + 06Ch]
mov dword ptr [esp + 028h], ecx
lea ecx, [esi + esi*2 + 0B7h]
lea ebp, [edi + ecx*8]
mov ecx, ebp
mov dword ptr [esp + 0B0h], 0
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
xor bl, bl
call near ptr _ZNK5CDoor8IsClosedEv
test al, al
je short loc_6a6b9f
mov edx, dword ptr [esp + 0BCh]
mov eax, dword ptr [edi + edx*4 + 0648h]
push 0400h
push offset _ZN17CVehicleModelInfo17ClearAtomicFlagCBEP8RwObjectPv
push eax
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
add esp, 0Ch
mov bl, 1
loc_6a6b9f:
mov ecx, dword ptr [esp + 0C4h]
push ecx
mov ecx, ebp
call near ptr _ZN5CDoor4OpenEf
test bl, bl
je near ptr loc_6a6c62
lea edx, [esi + esi*2]
fld dword ptr [edi + edx*8 + 05BCh]
lea eax, [edi + edx*8]
fcomp dword ptr [eax + 05C4h]
fnstsw ax
test ah, 044h
jnp near ptr loc_6a6d2c
mov eax, dword ptr [esp + 0BCh]
mov ecx, dword ptr [edi + eax*4 + 0648h]
push 0400h
push offset _ZN17CVehicleModelInfo15SetAtomicFlagCBEP8RwObjectPv
push ecx
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
mov al, byte ptr [esp + 0D4h]
add esp, 0Ch
test al, al
je near ptr loc_6a6d2c
push 0
lea edx, [esi + 04Eh]
push edx
lea ecx, [edi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
mov eax, dword ptr [esp + 0B8h]
test eax, eax
je near ptr loc_6a6d2c
lea ecx, [esp + 010h]
push ecx
push -1
push 042700000h
push eax
lea ecx, [esp + 08Ch]
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
call near ptr _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector
mov byte ptr [esp + 0B0h], 1
jmp near ptr loc_6a6d08
loc_6a6c62:
fld dword ptr [esp + 0C4h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_6a6d2c
lea ebp, [edi + 05A0h]
push esi
mov ecx, ebp
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
cmp eax, 1
mov ecx, ebp
jne short loc_6a6c93
push 0
jmp short loc_6a6ca2
loc_6a6c93:
push esi
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
cmp eax, 3
jne short loc_6a6ca8
push 2
mov ecx, ebp
loc_6a6ca2:
push esi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
loc_6a6ca8:
mov al, byte ptr [esp + 0C8h]
test al, al
je short loc_6a6d2c
push 0
lea eax, [esi + 054h]
push eax
lea ecx, [edi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
mov eax, dword ptr [esp + 0B8h]
test eax, eax
je short loc_6a6d2c
lea ecx, [esp + 010h]
push ecx
push -1
push 042F00000h
push eax
lea ecx, [esp + 08Ch]
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
call near ptr _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector
mov byte ptr [esp + 0B0h], 2
loc_6a6d08:
lea edx, [esp + 07Ch]
push 0
push edx
call near ptr _Z19GetEventGlobalGroupv
mov ecx, eax
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 07Ch]
mov byte ptr [esp + 0B0h], 0
call near ptr _ZN16CEventSoundQuietD2Ev
loc_6a6d2c:
lea eax, [esi + esi*2]
movzx ecx, byte ptr [edi + eax*8 + 05C2h]
fld dword ptr [edi + eax*8 + 05C4h]
lea edi, [edi + eax*8]
fstp dword ptr [esp + ecx*4 + 01Ch]
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
push edx
push eax
push ecx
lea ecx, [esp + 040h]
call near ptr _ZN7CMatrix9SetRotateEfff
fld dword ptr [esp + 064h]
lea ecx, [esp + 034h]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 064h]
fld dword ptr [esp + 068h]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 06Ch]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 06Ch]
call near ptr _ZNK7CMatrix8UpdateRWEv
lea ecx, [esp + 034h]
mov dword ptr [esp + 0B0h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
pop esi
pop ebp
pop ebx
loc_6a6da1:
mov ecx, dword ptr [esp + 09Ch]
pop edi
mov dword ptr fs:[0], ecx
add esp, 0A4h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
