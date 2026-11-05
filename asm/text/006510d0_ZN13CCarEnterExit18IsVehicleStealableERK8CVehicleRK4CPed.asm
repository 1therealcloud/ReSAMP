.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN19CUpsideDownCarCheck15IsCarUpsideDownEPK8CVehicle:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle11IsOnItsSideEv:near
extern _ZNK8CVehicle12IsUpsideDownEv:near
extern _ZNK8CVehicle23IsLawEnforcementVehicleEv:near
extern sub_5f7db0:near
extern sub_5f7f40:near
extern sub_601bc0:near
extern sub_6509b0:near
extern sub_6d5400:near
extern unk_858edc:byte
public _ZN13CCarEnterExit18IsVehicleStealableERK8CVehicleRK4CPed
public loc_651104
public loc_651122
public loc_6511a0
public loc_6511b9
public loc_651201
.text segment byte public use32 'CODE'
_ZN13CCarEnterExit18IsVehicleStealableERK8CVehicleRK4CPed:
sub esp, 030h
push esi
mov esi, dword ptr [esp + 038h]
mov eax, dword ptr [esi + 0594h]
cmp eax, 4
push edi
je near ptr loc_651201
cmp eax, 3
je near ptr loc_651201
mov eax, dword ptr [esi + 0590h]
test eax, eax
je short loc_651104
cmp eax, 9
jne near ptr loc_651201
loc_651104:
mov al, byte ptr [esi + 04A4h]
cmp al, 1
mov edi, dword ptr [esp + 040h]
je short loc_651122
cmp al, 3
je short loc_651122
cmp dword ptr [edi + 058Ch], esi
jne near ptr loc_651201
loc_651122:
push esi
lea ecx, [esp + 0Ch]
call near ptr _ZN19CUpsideDownCarCheck15IsCarUpsideDownEPK8CVehicle
test al, al
jne near ptr loc_651201
mov ecx, esi
call near ptr sub_6d5400
test al, al
je near ptr loc_651201
mov ecx, esi
call near ptr _ZNK8CVehicle23IsLawEnforcementVehicleEv
test al, al
jne near ptr loc_651201
mov ecx, dword ptr [esi + 0460h]
test ecx, ecx
je short loc_6511a0
cmp byte ptr [ecx + 0484h], 2
je near ptr loc_651201
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_651201
mov eax, dword ptr [esi + 0460h]
mov ecx, dword ptr [edi + 047Ch]
push eax
call near ptr sub_601bc0
test al, al
jne short loc_651201
mov ecx, dword ptr [esi + 0460h]
push ecx
push edi
call near ptr sub_5f7f40
add esp, 8
test al, al
jne short loc_651201
loc_6511a0:
push edi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je short loc_6511b9
push esi
mov ecx, eax
call near ptr sub_5f7db0
test al, al
jne short loc_651201
loc_6511b9:
mov eax, dword ptr [esi + 0490h]
test eax, eax
jne short loc_651201
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[unk_858edc]
fnstsw ax
test ah, 041h
jne short loc_651201
mov ecx, esi
call near ptr _ZNK8CVehicle12IsUpsideDownEv
test al, al
jne short loc_651201
mov ecx, esi
call near ptr _ZNK8CVehicle11IsOnItsSideEv
test al, al
jne short loc_651201
push esi
call near ptr sub_6509b0
add esp, 4
test al, al
je short loc_651201
pop edi
mov al, 1
pop esi
add esp, 030h
ret
loc_651201:
pop edi
xor al, al
pop esi
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
