.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN11CTheScripts26ClearSpaceForMissionEntityERK7CVectorP7CEntity:near
extern _ZN6CWorld19FindGroundZForCoordEff:near
extern _ZN7CEntity40GetDistanceFromCentreOfMassToBaseOfModelEv:near
extern _ZN9CPedGroup8TeleportERK7CVector:near
extern _ZNK19CPedGroupMembership8IsLeaderEPK4CPed:near
extern unk_859014:byte
public _ZN14CRunningScript18SetCharCoordinatesEP4CPedfffbb
public loc_464ddc
public loc_464dde
public loc_464e05
public loc_464e80
public loc_464e97
public loc_464f0a
.text segment byte public use32 'CODE'
_ZN14CRunningScript18SetCharCoordinatesEP4CPedfffbb:
sub esp, 0Ch
push esi
push edi
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je short loc_464ddc
mov esi, dword ptr [edi + 058Ch]
jmp short loc_464dde
loc_464ddc:
xor esi, esi
loc_464dde:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_859014]
fnstsw ax
test ah, 041h
jp short loc_464e05
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
push eax
push ecx
call near ptr _ZN6CWorld19FindGroundZForCoordEff
fstp dword ptr [esp + 02Ch]
add esp, 8
loc_464e05:
test esi, esi
je short loc_464e80
mov ecx, esi
call near ptr _ZN7CEntity40GetDistanceFromCentreOfMassToBaseOfModelEv
fadd dword ptr [esp + 024h]
mov eax, dword ptr [esi + 0590h]
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 020h]
fst dword ptr [esp + 024h]
push 0
fstp dword ptr [esp + 014h]
mov dword ptr [esp + 010h], eax
sub esp, 0Ch
mov ecx, edx
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [esi]
mov dword ptr [eax + 8], ecx
mov ecx, esi
call dword ptr [edx + 038h]
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esp + 8], edx
lea edx, [esp + 8]
push esi
push edx
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], ecx
call near ptr _ZN11CTheScripts26ClearSpaceForMissionEntityERK7CVectorP7CEntity
add esp, 8
pop edi
pop esi
add esp, 0Ch
ret 018h
loc_464e80:
mov al, byte ptr [esp + 02Ch]
test al, al
je short loc_464e97
mov ecx, edi
call near ptr _ZN7CEntity40GetDistanceFromCentreOfMassToBaseOfModelEv
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
loc_464e97:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 8], eax
lea eax, [esp + 8]
push edi
push eax
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
call near ptr _ZN11CTheScripts26ClearSpaceForMissionEntityERK7CVectorP7CEntity
push edi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov esi, eax
add esp, 0Ch
test esi, esi
je short loc_464f0a
push edi
lea ecx, [esi + 8]
call near ptr _ZNK19CPedGroupMembership8IsLeaderEPK4CPed
test al, al
je short loc_464f0a
mov al, byte ptr [esp + 028h]
test al, al
je short loc_464f0a
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 8], ecx
lea ecx, [esp + 8]
push ecx
mov ecx, esi
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
call near ptr _ZN9CPedGroup8TeleportERK7CVector
pop edi
pop esi
add esp, 0Ch
ret 018h
loc_464f0a:
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 010h], ecx
push 0
mov dword ptr [esp + 0Ch], edx
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [edi]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 020h]
mov dword ptr [eax + 8], ecx
mov ecx, edi
call dword ptr [edx + 038h]
pop edi
pop esi
add esp, 0Ch
ret 018h
db 090h,090h,090h,090h
.text ends
end
