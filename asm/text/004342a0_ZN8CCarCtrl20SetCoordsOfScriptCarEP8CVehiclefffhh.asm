.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile19PlaceOnRoadProperlyEv:near
extern _ZN11CTheScripts26ClearSpaceForMissionEntityERK7CVectorP7CEntity:near
extern _ZN11CTheScripts9StuckCarsE:byte
extern _ZN14CStuckCarCheck20ClearStuckFlagForCarEi:near
extern _ZN5CBike19PlaceOnRoadProperlyEv:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CWorld19FindGroundZForCoordEff:near
extern _ZN7CEntity40GetDistanceFromCentreOfMassToBaseOfModelEv:near
extern _ZN8CCarCtrl33JoinCarWithRoadAccordingToMissionEP8CVehicle:near
extern unk_859014:byte
public _ZN8CCarCtrl20SetCoordsOfScriptCarEP8CVehiclefffhh
public loc_4342f9
public loc_434310
public loc_43439d
public loc_4343b5
public loc_4343bc
public loc_4343f5
.text segment byte public use32 'CODE'
_ZN8CCarCtrl20SetCoordsOfScriptCarEP8CVehiclefffhh:
fld dword ptr [esp + 010h]
sub esp, 0Ch
fcomp dword ptr ds:[unk_859014]
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [edi]
mov ecx, esi
sub ecx, edx
mov eax, 06572EC3h
imul ecx
mov ecx, dword ptr [edi + 4]
sar edx, 6
mov eax, edx
shr eax, 01Fh
add edx, eax
movzx edi, byte ptr [ecx + edx*1]
fnstsw ax
shl edx, 8
add edi, edx
test ah, 041h
jp short loc_4342f9
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 01Ch]
push edx
push eax
call near ptr _ZN6CWorld19FindGroundZForCoordEff
fstp dword ptr [esp + 02Ch]
add esp, 8
loc_4342f9:
mov al, byte ptr [esp + 02Ch]
test al, al
je short loc_434310
mov ecx, esi
call near ptr _ZN7CEntity40GetDistanceFromCentreOfMassToBaseOfModelEv
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
loc_434310:
mov edx, dword ptr [esi]
push 0
mov ecx, esi
call dword ptr [edx + 010h]
push edi
mov ecx, offset _ZN11CTheScripts9StuckCarsE
call near ptr _ZN14CStuckCarCheck20ClearStuckFlagForCarEi
mov ecx, dword ptr [esp + 020h]
mov eax, dword ptr [esi + 0590h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [esp + 028h]
push ecx
sub esp, 0Ch
mov dword ptr [esp + 020h], edx
cmp eax, 5
mov eax, dword ptr [esp + 02Ch]
mov ecx, eax
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esi]
mov dword ptr [edx + 8], ecx
mov ecx, esi
jne short loc_43439d
call dword ptr [eax + 038h]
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
mov byte ptr [esi + 03BBh], 0
pop edi
pop esi
add esp, 0Ch
ret
loc_43439d:
call dword ptr [eax + 038h]
mov eax, dword ptr [esi + 0590h]
sub eax, 0
je short loc_4343b5
sub eax, 9
je short loc_4343f5
sub eax, 2
jne short loc_4343bc
loc_4343b5:
mov ecx, esi
call near ptr _ZN11CAutomobile19PlaceOnRoadProperlyEv
loc_4343bc:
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
push esi
call near ptr _ZN8CCarCtrl33JoinCarWithRoadAccordingToMissionEP8CVehicle
add esp, 0Ch
pop edi
mov byte ptr [esi + 03BBh], 0
pop esi
add esp, 0Ch
ret
loc_4343f5:
mov ecx, esi
call near ptr _ZN5CBike19PlaceOnRoadProperlyEv
jmp short loc_4343bc
db 090h,090h
.text ends
end
