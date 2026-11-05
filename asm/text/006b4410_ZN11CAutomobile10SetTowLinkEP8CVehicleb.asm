.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__SetPositionVector:near
extern _ZN11CAutomobile19PlaceOnRoadProperlyEv:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle:near
extern _ZN9CPhysical15AddToMovingListEv:near
extern _ZN9CPhysical20RemoveFromMovingListEv:near
extern dummy_406D70:near
extern sub_6dfc50:near
extern unk_8d3140:byte
public _ZN11CAutomobile10SetTowLinkEP8CVehicleb
public loc_6b4446
public loc_6b4451
public loc_6b4455
public loc_6b445e
public loc_6b44ea
public loc_6b44fa
public loc_6b4511
public loc_6b4518
public loc_6b452b
public loc_6b4532
public loc_6b4572
public loc_6b4575
public loc_6b45c1
.text segment byte public use32 'CODE'
_ZN11CAutomobile10SetTowLinkEP8CVehicleb:
sub esp, 024h
push ebx
mov ebx, dword ptr [esp + 02Ch]
test ebx, ebx
push esi
push edi
mov esi, ecx
je short loc_6b4446
mov eax, dword ptr [esi + 04C4h]
test eax, eax
lea edi, [esi + 04C4h]
jne short loc_6b4446
mov al, byte ptr [esi + 036h]
shr al, 3
cmp al, 3
je short loc_6b4451
cmp al, 0Ah
je short loc_6b4451
cmp al, 4
je short loc_6b4451
cmp al, 2
je short loc_6b4455
loc_6b4446:
pop edi
pop esi
xor al, al
pop ebx
add esp, 024h
ret 8
loc_6b4451:
cmp al, 2
jne short loc_6b445e
loc_6b4455:
push esi
call near ptr _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle
add esp, 4
loc_6b445e:
mov al, byte ptr [esi + 036h]
and al, 7
or al, 050h
push edi
mov ecx, ebx
mov byte ptr [esi + 036h], al
mov dword ptr [edi], ebx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
lea eax, [ebx + 04C8h]
push eax
mov ecx, esi
mov dword ptr [eax], esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
mov ecx, dword ptr [edi]
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
mov ecx, esi
call near ptr _ZN9CPhysical15AddToMovingListEv
mov ecx, dword ptr [edi]
call near ptr _ZN9CPhysical15AddToMovingListEv
mov al, byte ptr [esp + 038h]
test al, al
je near ptr loc_6b45c1
mov ax, word ptr [ebx + 022h]
cmp ax, 020Dh
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0
je short loc_6b44ea
cmp ax, 0213h
jne short loc_6b44fa
loc_6b44ea:
mov ecx, dword ptr [edi]
mov dx, word ptr ds:[unk_8d3140]
mov word ptr [ecx + 086Ch], dx
loc_6b44fa:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_6b4511
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
fstp dword ptr [esp + 038h]
jmp short loc_6b4518
loc_6b4511:
mov eax, dword ptr [ebx + 010h]
mov dword ptr [esp + 038h], eax
loc_6b4518:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_6b452b
mov edx, dword ptr [esp + 038h]
push edx
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_6b4532
loc_6b452b:
mov eax, dword ptr [esp + 038h]
mov dword ptr [esi + 010h], eax
loc_6b4532:
mov edx, dword ptr [esi]
push esi
push 1
lea eax, [esp + 014h]
push eax
mov ecx, esi
call dword ptr [edx + 0ECh]
test al, al
je near ptr loc_6b4446
mov edx, dword ptr [ebx]
push esi
push 1
lea eax, [esp + 020h]
push eax
mov ecx, ebx
call dword ptr [edx + 0F0h]
test al, al
je near ptr loc_6b4446
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6b4572
add eax, 030h
jmp short loc_6b4575
loc_6b4572:
lea eax, [esi + 4]
loc_6b4575:
push eax
lea ecx, [esp + 010h]
call near ptr dummy_406D70
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 0Ch]
lea ecx, [esp + 024h]
push ecx
mov ecx, esi
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 030h]
call near ptr CPlaceable__SetPositionVector
mov ecx, esi
call near ptr _ZN11CAutomobile19PlaceOnRoadProperlyEv
pop edi
pop esi
mov al, 1
pop ebx
add esp, 024h
ret 8
loc_6b45c1:
push 0
push 1
mov ecx, esi
call near ptr sub_6dfc50
pop edi
pop esi
mov al, 1
pop ebx
add esp, 024h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
