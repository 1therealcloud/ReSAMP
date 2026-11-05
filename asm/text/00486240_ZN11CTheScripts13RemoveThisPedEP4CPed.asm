.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPopulation20ms_nTotalMissionPedsE:byte
extern _ZN6CWorld31RemoveReferencesToDeletedObjectEP7CEntity:near
extern _ZN8CVehicle12RemoveDriverEb:near
extern _ZN8CVehicle15RemovePassengerEP4CPed:near
extern _ZN8CVehicle22ChangeLawEnforcerStateEh:near
extern _ZNK8CVehicle23IsLawEnforcementVehicleEv:near
public _ZN11CTheScripts13RemoveThisPedEP4CPed
public loc_4862a9
public loc_4862d0
public loc_4862d6
public loc_4862f2
.text segment byte public use32 'CODE'
_ZN11CTheScripts13RemoveThisPedEP4CPed:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je near ptr loc_4862f2
mov cl, byte ptr [esi + 0484h]
mov eax, dword ptr [esi + 046Ch]
cmp cl, 2
push ebx
sete bl
test ah, 1
je short loc_4862d6
mov ecx, dword ptr [esi + 058Ch]
test ecx, ecx
je short loc_4862d6
cmp dword ptr [ecx + 0460h], esi
jne short loc_4862d0
push 0
call near ptr _ZN8CVehicle12RemoveDriverEb
mov eax, dword ptr [esi + 058Ch]
mov cl, byte ptr [eax + 036h]
and cl, 7
or cl, 020h
mov byte ptr [eax + 036h], cl
mov eax, dword ptr [esi + 058Ch]
cmp dword ptr [eax + 04F8h], 5
jne short loc_4862a9
mov dword ptr [eax + 04F8h], 1
loc_4862a9:
cmp dword ptr [esi + 0598h], 6
jne short loc_4862d6
mov ecx, dword ptr [esi + 058Ch]
call near ptr _ZNK8CVehicle23IsLawEnforcementVehicleEv
test al, al
je short loc_4862d6
mov ecx, dword ptr [esi + 058Ch]
push 0
call near ptr _ZN8CVehicle22ChangeLawEnforcerStateEh
jmp short loc_4862d6
loc_4862d0:
push esi
call near ptr _ZN8CVehicle15RemovePassengerEP4CPed
loc_4862d6:
push esi
call near ptr _ZN6CWorld31RemoveReferencesToDeletedObjectEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [edx]
test bl, bl
pop ebx
je short loc_4862f2
dec dword ptr ds:[_ZN11CPopulation20ms_nTotalMissionPedsE]
loc_4862f2:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
