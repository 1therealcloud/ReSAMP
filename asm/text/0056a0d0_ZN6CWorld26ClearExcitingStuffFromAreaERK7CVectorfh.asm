.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CGarages__StoreCarAtImpoundLot:near
extern _Z13FindPlayerPedi:near
extern _ZN10CExplosion25RemoveAllExplosionsInAreaE7CVectorf:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN11CPopulation9RemovePedEP4CPed:near
extern _ZN12CFireManager15ExtinguishPointE7CVectorf:near
extern _ZN15CProjectileInfo20RemoveAllProjectilesEv:near
extern _ZN4CPed12CanBeDeletedEv:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CWorld27ExtinguishAllCarFiresInAreaE7CVectorf:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN7CObject26DeleteAllTempObjectsInAreaE7CVectorf:near
extern _ZN8CCarCtrl32RemoveFromInterestingVehicleListEP8CVehicle:near
extern _ZN8CGarages26IsPointWithinHideOutGarageER7CVector:near
extern _ZN8CPickups24RemoveUnnecessaryPickupsERK7CVectorf:near
extern _ZN8CVehicle15RemovePassengerEP4CPed:near
extern _ZN9CPhysical20RemoveFromMovingListEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle12CanBeDeletedEv:near
extern gFireManager:byte
extern sub_423ea0:near
extern sub_5f69e0:near
extern sub_707770:near
public _ZN6CWorld26ClearExcitingStuffFromAreaERK7CVectorfh
public loc_56a100
public loc_56a13f
public loc_56a142
public loc_56a1a7
public loc_56a1b0
public loc_56a1cb
public loc_56a1e6
public loc_56a1f0
public loc_56a230
public loc_56a24b
public loc_56a25a
public loc_56a27b
public loc_56a287
public loc_56a28a
public loc_56a2fa
public loc_56a2fd
public loc_56a333
public loc_56a339
public loc_56a350
public loc_56a368
public loc_56a377
public loc_56a38d
public loc_56a3b1
public loc_56a3b9
public loc_56a3dc
public loc_56a478
.text segment byte public use32 'CODE'
_ZN6CWorld26ClearExcitingStuffFromAreaERK7CVectorfh:
sub esp, 01Ch
mov eax, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push ebx
mov ebx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push ebp
mov ebp, dword ptr [ebx + 8]
push esi
push edi
xor edi, edi
cmp ebp, edi
mov dword ptr [esp + 014h], eax
jle near ptr loc_56a1cb
mov dword ptr [esp + 010h], edi
jmp short loc_56a100
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_56a100:
mov eax, dword ptr [ebx + 4]
cmp byte ptr [edi + eax*1], 0
js near ptr loc_56a1b0
mov esi, dword ptr [ebx]
add esi, dword ptr [esp + 010h]
je near ptr loc_56a1b0
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_56a1b0
mov ecx, esi
call near ptr _ZN4CPed12CanBeDeletedEv
test al, al
je short loc_56a1b0
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_56a13f
add eax, 030h
jmp short loc_56a142
loc_56a13f:
lea eax, [esi + 4]
loc_56a142:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr [esp + 024h], edx
fld dword ptr [esp + 024h]
fsub dword ptr [eax + 4]
mov dword ptr [esp + 020h], ecx
fld dword ptr [esp + 020h]
fsub dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 034h]
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_56a1b0
push -1
call near ptr _Z13FindPlayerPedi
push eax
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 8
test eax, eax
je short loc_56a1a7
push esi
lea ecx, [eax + 8]
call near ptr sub_5f69e0
test al, al
jne short loc_56a1b0
loc_56a1a7:
push esi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
loc_56a1b0:
mov ecx, dword ptr [esp + 010h]
inc edi
add ecx, 07C4h
cmp edi, ebp
mov dword ptr [esp + 010h], ecx
jl near ptr loc_56a100
mov eax, dword ptr [esp + 014h]
loc_56a1cb:
mov edx, dword ptr [eax + 8]
xor ecx, ecx
cmp edx, ecx
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 018h], ecx
jle near ptr loc_56a3dc
mov dword ptr [esp + 010h], ecx
jmp short loc_56a1f0
loc_56a1e6:
mov eax, dword ptr [esp + 014h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_56a1f0:
mov edx, dword ptr [eax + 4]
cmp byte ptr [ecx + edx*1], 0
js near ptr loc_56a3b9
mov esi, dword ptr [eax]
add esi, dword ptr [esp + 010h]
je near ptr loc_56a3b9
push -1
call near ptr _Z13FindPlayerPedi
push eax
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov ebp, eax
mov al, byte ptr [esi + 0488h]
add esp, 8
xor edi, edi
test al, al
jbe short loc_56a25a
lea ebx, [esi + 0464h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_56a230:
mov eax, dword ptr [ebx]
test eax, eax
je short loc_56a24b
test ebp, ebp
je short loc_56a24b
push eax
lea ecx, [ebp + 8]
call near ptr sub_5f69e0
test al, al
jne near ptr loc_56a3b9
loc_56a24b:
movzx eax, byte ptr [esi + 0488h]
inc edi
add ebx, 4
cmp edi, eax
jl short loc_56a230
loc_56a25a:
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0584h]
add esp, 4
cmp esi, ecx
jne short loc_56a27b
cmp dword ptr [esi + 0590h], 5
je near ptr loc_56a3b9
loc_56a27b:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_56a287
add eax, 030h
jmp short loc_56a28a
loc_56a287:
lea eax, [esi + 4]
loc_56a28a:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr [esp + 024h], edx
fld dword ptr [esp + 024h]
fsub dword ptr [eax + 4]
mov dword ptr [esp + 020h], ecx
fld dword ptr [esp + 020h]
fsub dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 034h]
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne near ptr loc_56a3b9
test byte ptr [esi + 0428h], 8
jne near ptr loc_56a3b9
mov ecx, esi
call near ptr _ZNK8CVehicle12CanBeDeletedEv
test al, al
je near ptr loc_56a3b9
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_56a2fa
add eax, 030h
jmp short loc_56a2fd
loc_56a2fa:
lea eax, [esi + 4]
loc_56a2fd:
push eax
call near ptr _ZN8CGarages26IsPointWithinHideOutGarageER7CVector
add esp, 4
test al, al
jne near ptr loc_56a3b9
mov eax, dword ptr [esi + 0460h]
test eax, eax
lea edi, [esi + 0460h]
je short loc_56a339
push eax
call near ptr _ZN11CPopulation9RemovePedEP4CPed
mov ecx, dword ptr [edi]
add esp, 4
test ecx, ecx
je short loc_56a333
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_56a333:
mov dword ptr [edi], 0
loc_56a339:
mov al, byte ptr [esi + 0488h]
xor ebx, ebx
test al, al
jbe short loc_56a377
lea ebp, [esi + 0464h]
jmp short loc_56a350
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_56a350:
mov edi, dword ptr [ebp]
test edi, edi
je short loc_56a368
push edi
mov ecx, esi
call near ptr _ZN8CVehicle15RemovePassengerEP4CPed
push edi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
loc_56a368:
movzx ecx, byte ptr [esi + 0488h]
inc ebx
add ebp, 4
cmp ebx, ecx
jl short loc_56a350
loc_56a377:
push esi
call near ptr sub_423ea0
add esp, 4
test al, al
je short loc_56a38d
push esi
call near ptr CGarages__StoreCarAtImpoundLot
add esp, 4
loc_56a38d:
push esi
call near ptr _ZN8CCarCtrl32RemoveFromInterestingVehicleListEP8CVehicle
mov edx, dword ptr [esi]
add esp, 4
mov ecx, esi
call dword ptr [edx + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_56a3b1
cmp al, 5
jae short loc_56a3b1
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_56a3b1:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_56a3b9:
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 01Ch]
inc ecx
add edx, 0A18h
cmp ecx, eax
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 010h], edx
jl near ptr loc_56a1e6
loc_56a3dc:
mov esi, dword ptr [esp + 034h]
mov edi, dword ptr [esp + 030h]
push esi
sub esp, 0Ch
mov ecx, edi
mov eax, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
call near ptr _ZN7CObject26DeleteAllTempObjectsInAreaE7CVectorf
add esp, 010h
push esi
sub esp, 0Ch
mov edx, edi
mov ecx, dword ptr [edx]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
mov ecx, offset gFireManager
mov dword ptr [eax + 8], edx
call near ptr _ZN12CFireManager15ExtinguishPointE7CVectorf
push esi
sub esp, 0Ch
mov eax, edi
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr _ZN6CWorld27ExtinguishAllCarFiresInAreaE7CVectorf
add esp, 010h
push esi
sub esp, 0Ch
mov ecx, edi
mov eax, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
call near ptr _ZN10CExplosion25RemoveAllExplosionsInAreaE7CVectorf
mov al, byte ptr [esp + 048h]
add esp, 010h
test al, al
je short loc_56a478
call near ptr _ZN15CProjectileInfo20RemoveAllProjectilesEv
call near ptr sub_707770
loc_56a478:
push esi
push edi
call near ptr _ZN8CPickups24RemoveUnnecessaryPickupsERK7CVectorf
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
