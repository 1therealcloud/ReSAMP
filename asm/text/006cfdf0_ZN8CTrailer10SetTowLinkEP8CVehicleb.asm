.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__SetPositionVector:near
extern _ZN11CAutomobile19PlaceOnRoadProperlyEv:near
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEif:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZN9CPhysical15AddToMovingListEv:near
extern _ZN9CPhysical20RemoveFromMovingListEv:near
extern sub_6e0050:near
extern unk_859948:byte
public _ZN8CTrailer10SetTowLinkEP8CVehicleb
public loc_6cfe16
public loc_6cfe20
public loc_6cfe8c
public loc_6cfea3
public loc_6cfeaa
public loc_6cfebd
public loc_6cfec4
public loc_6cff34
public loc_6cff37
public loc_6cffa6
public loc_6cffb1
.text segment byte public use32 'CODE'
_ZN8CTrailer10SetTowLinkEP8CVehicleb:
sub esp, 024h
push esi
push edi
mov edi, dword ptr [esp + 030h]
test edi, edi
mov esi, ecx
je short loc_6cfe16
mov al, byte ptr [esi + 036h]
mov cl, al
shr cl, 3
cmp cl, 3
je short loc_6cfe20
cmp cl, 0Ah
je short loc_6cfe20
cmp cl, 4
je short loc_6cfe20
loc_6cfe16:
pop edi
xor al, al
pop esi
add esp, 024h
ret 8
loc_6cfe20:
and al, 7
or al, 050h
mov byte ptr [esi + 036h], al
lea eax, [esi + 04C4h]
push eax
mov ecx, edi
mov dword ptr [eax], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
lea eax, [edi + 04C8h]
push eax
mov ecx, esi
mov dword ptr [eax], esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
mov ecx, edi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
mov ecx, esi
call near ptr _ZN9CPhysical15AddToMovingListEv
mov ecx, edi
call near ptr _ZN9CPhysical15AddToMovingListEv
mov al, byte ptr [esp + 034h]
test al, al
je near ptr loc_6cffa6
fld dword ptr [esi + 09ECh]
fcomp dword ptr ds:[unk_859948]
fnstsw ax
test ah, 041h
jne short loc_6cfe8c
mov dword ptr [esi + 09ECh], 0
loc_6cfe8c:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6cfea3
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
fstp dword ptr [esp + 034h]
jmp short loc_6cfeaa
loc_6cfea3:
mov eax, dword ptr [edi + 010h]
mov dword ptr [esp + 034h], eax
loc_6cfeaa:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_6cfebd
mov edx, dword ptr [esp + 034h]
push edx
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_6cfec4
loc_6cfebd:
mov eax, dword ptr [esp + 034h]
mov dword ptr [esi + 010h], eax
loc_6cfec4:
mov edx, dword ptr [esi]
push esi
push 1
lea eax, [esp + 010h]
push eax
mov ecx, esi
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
call dword ptr [edx + 0ECh]
test al, al
je near ptr loc_6cfe16
mov edx, dword ptr [edi]
push esi
push 1
lea eax, [esp + 01Ch]
push eax
mov ecx, edi
call dword ptr [edx + 0F0h]
test al, al
je near ptr loc_6cfe16
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6cff34
add eax, 030h
jmp short loc_6cff37
loc_6cff34:
lea eax, [esi + 4]
loc_6cff37:
fld dword ptr [esp + 8]
lea ecx, [esp + 020h]
fsub dword ptr [eax]
push ecx
mov ecx, esi
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fsub dword ptr [eax + 8]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 0Ch]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 02Ch]
call near ptr CPlaceable__SetPositionVector
lea edx, [edi + 044h]
mov ecx, dword ptr [edx]
lea eax, [esi + 044h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [edx + 8]
mov ecx, esi
mov dword ptr [eax + 8], edx
call near ptr _ZN11CAutomobile19PlaceOnRoadProperlyEv
jmp short loc_6cffb1
loc_6cffa6:
push 0
push 1
mov ecx, edi
call near ptr sub_6e0050
loc_6cffb1:
push 0
push 071h
lea ecx, [edi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
pop edi
mov al, 1
pop esi
add esp, 024h
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
