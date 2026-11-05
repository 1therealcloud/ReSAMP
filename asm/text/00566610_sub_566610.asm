.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CGarages__StoreCarAtImpoundLot:near
extern _Z13FindPlayerPedi:near
extern _ZN11CPopulation9RemovePedEP4CPed:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN8CCarCtrl32RemoveFromInterestingVehicleListEP8CVehicle:near
extern _ZN8CVehicle15RemovePassengerEP4CPed:near
extern _ZNK8CVehicle12CanBeDeletedEv:near
extern sub_423ea0:near
public sub_566610
public loc_566640
public loc_56667a
public loc_566686
public loc_566689
public loc_566750
public loc_566756
public loc_566768
public loc_566780
public loc_566793
public loc_5667a9
public loc_5667c8
public loc_5667e4
.text segment byte public use32 'CODE'
sub_566610:
sub esp, 01Ch
push ebx
push ebp
push edi
mov edi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov ebx, dword ptr [edi + 8]
xor ebp, ebp
cmp ebx, ebp
mov dword ptr [esp + 014h], edi
mov dword ptr [esp + 018h], ebx
mov dword ptr [esp + 010h], ebp
jle near ptr loc_5667e4
mov dword ptr [esp + 0Ch], ebp
push esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_566640:
mov eax, dword ptr [edi + 4]
cmp byte ptr [eax + ebp*1], 0
js near ptr loc_5667c8
mov esi, dword ptr [edi]
add esi, dword ptr [esp + 010h]
je near ptr loc_5667c8
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0584h]
add esp, 4
cmp esi, ecx
jne short loc_56667a
cmp dword ptr [esi + 0590h], 5
je near ptr loc_5667c8
loc_56667a:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_566686
add eax, 030h
jmp short loc_566689
loc_566686:
lea eax, [esi + 4]
loc_566689:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 020h], ecx
fld dword ptr [esp + 020h]
fcomp dword ptr [esp + 030h]
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 024h], edx
fnstsw ax
test ah, 1
jne near ptr loc_5667c8
fld dword ptr [esp + 020h]
fcomp dword ptr [esp + 03Ch]
fnstsw ax
test ah, 041h
jp near ptr loc_5667c8
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 1
jne near ptr loc_5667c8
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 040h]
fnstsw ax
test ah, 041h
jp near ptr loc_5667c8
fld dword ptr [esp + 028h]
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 1
jne near ptr loc_5667c8
fld dword ptr [esp + 028h]
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 041h
jp near ptr loc_5667c8
test byte ptr [esi + 0428h], 8
jne near ptr loc_5667c8
mov ecx, esi
call near ptr _ZNK8CVehicle12CanBeDeletedEv
test al, al
je near ptr loc_5667c8
mov eax, dword ptr [esi + 0460h]
test eax, eax
lea edi, [esi + 0460h]
je short loc_566756
push eax
call near ptr _ZN11CPopulation9RemovePedEP4CPed
mov ecx, dword ptr [edi]
add esp, 4
test ecx, ecx
je short loc_566750
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_566750:
mov dword ptr [edi], 0
loc_566756:
mov al, byte ptr [esi + 0488h]
xor ebx, ebx
test al, al
jbe short loc_566793
lea ebp, [esi + 0464h]
loc_566768:
mov edi, dword ptr [ebp]
test edi, edi
je short loc_566780
push edi
mov ecx, esi
call near ptr _ZN8CVehicle15RemovePassengerEP4CPed
push edi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
loc_566780:
movzx ecx, byte ptr [esi + 0488h]
inc ebx
add ebp, 4
cmp ebx, ecx
jl short loc_566768
mov ebp, dword ptr [esp + 014h]
loc_566793:
push esi
call near ptr sub_423ea0
add esp, 4
test al, al
je short loc_5667a9
push esi
call near ptr CGarages__StoreCarAtImpoundLot
add esp, 4
loc_5667a9:
push esi
call near ptr _ZN8CCarCtrl32RemoveFromInterestingVehicleListEP8CVehicle
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 8
push 1
mov ecx, esi
call dword ptr [edx]
mov edi, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 01Ch]
loc_5667c8:
mov ecx, dword ptr [esp + 010h]
inc ebp
add ecx, 0A18h
cmp ebp, ebx
mov dword ptr [esp + 014h], ebp
mov dword ptr [esp + 010h], ecx
jl near ptr loc_566640
pop esi
loc_5667e4:
pop edi
pop ebp
pop ebx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
