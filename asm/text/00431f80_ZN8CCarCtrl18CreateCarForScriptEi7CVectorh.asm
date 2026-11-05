.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo11IsBoatModelEi:near
extern _ZN11CAutomobile19PlaceOnRoadProperlyEv:near
extern _ZN11CTheScripts14MissionCleanUpE:byte
extern _ZN11CTheScripts26ClearSpaceForMissionEntityERK7CVectorP7CEntity:near
extern _ZN15CMissionCleanup15AddEntityToListEih:near
extern _ZN5CBike19PlaceOnRoadProperlyEv:near
extern _ZN5CBoatC2Eih:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CWorld19FindGroundZForCoordEff:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN7CEntity40GetDistanceFromCentreOfMassToBaseOfModelEv:near
extern _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle:near
extern _ZN8CCarCtrl32GetNewVehicleDependingOnCarModelEih:near
extern _ZN8CVehiclenwEj:near
extern _eh_handler_431f80:near
extern unk_859014:byte
public _ZN8CCarCtrl18CreateCarForScriptEi7CVectorh
public loc_431fd9
public loc_431fdb
public loc_43200a
public loc_432039
public loc_432042
public loc_4320a2
public loc_43210b
public loc_43213f
public loc_43216e
public loc_432177
public loc_432197
public loc_43219e
public loc_4321ae
public loc_432238
public loc_43227b
public loc_432297
.text segment byte public use32 'CODE'
_ZN8CCarCtrl18CreateCarForScriptEi7CVectorh:
push -1
push offset _eh_handler_431f80
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, dword ptr [esp + 01Ch]
push edi
push esi
call near ptr _ZN10CModelInfo11IsBoatModelEi
add esp, 4
test al, al
je near ptr loc_43210b
push 07E8h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 0Ch], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je short loc_431fd9
push 2
push esi
mov ecx, eax
call near ptr _ZN5CBoatC2Eih
mov esi, eax
jmp short loc_431fdb
loc_431fd9:
xor esi, esi
loc_431fdb:
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 018h], 0FFFFFFFFh
fcomp dword ptr ds:[unk_859014]
fnstsw ax
test ah, 041h
jp short loc_43200a
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 024h]
push eax
push ecx
call near ptr _ZN6CWorld19FindGroundZForCoordEff
fstp dword ptr [esp + 034h]
add esp, 8
loc_43200a:
mov ecx, esi
call near ptr _ZN7CEntity40GetDistanceFromCentreOfMassToBaseOfModelEv
fadd dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 024h]
fst dword ptr [esp + 02Ch]
mov eax, dword ptr [esi + 014h]
test eax, eax
fld dword ptr [esp + 028h]
je short loc_432039
mov dword ptr [eax + 030h], edx
mov eax, dword ptr [esi + 014h]
fstp dword ptr [eax + 034h]
mov ecx, dword ptr [esi + 014h]
fstp dword ptr [ecx + 038h]
jmp short loc_432042
loc_432039:
fstp dword ptr [esi + 8]
mov dword ptr [esi + 4], edx
fstp dword ptr [esi + 0Ch]
loc_432042:
lea eax, [esp + 024h]
push esi
push eax
call near ptr _ZN11CTheScripts26ClearSpaceForMissionEntityERK7CVectorP7CEntity
mov cl, byte ptr [esi + 036h]
mov dl, byte ptr [esi + 0428h]
and cl, 7
and dl, 0EFh
or cl, 020h
or dl, 8
push esi
mov byte ptr [esi + 036h], cl
mov byte ptr [esi + 0428h], dl
call near ptr _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle
mov bl, byte ptr [esp + 03Ch]
add esp, 0Ch
test bl, bl
mov byte ptr [esi + 03BAh], 0
mov byte ptr [esi + 03BBh], 0
mov dword ptr [esi + 03C8h], 041A00000h
mov byte ptr [esi + 03D0h], 014h
je short loc_4320a2
or dword ptr [esi + 01Ch], 040000h
loc_4320a2:
mov al, byte ptr [esi + 03DCh]
or al, 1
push esi
mov byte ptr [esi + 03DCh], al
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
test bl, bl
je near ptr loc_432297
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
movzx eax, byte ptr [ecx + edx*1]
shl edx, 8
push 1
add eax, edx
push eax
mov ecx, offset _ZN11CTheScripts14MissionCleanUpE
call near ptr _ZN15CMissionCleanup15AddEntityToListEih
pop edi
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_43210b:
push 2
push esi
call near ptr _ZN8CCarCtrl32GetNewVehicleDependingOnCarModelEih
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[unk_859014]
mov esi, eax
add esp, 8
fnstsw ax
test ah, 041h
jp short loc_43213f
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 024h]
push ecx
push edx
call near ptr _ZN6CWorld19FindGroundZForCoordEff
fstp dword ptr [esp + 034h]
add esp, 8
loc_43213f:
mov ecx, esi
call near ptr _ZN7CEntity40GetDistanceFromCentreOfMassToBaseOfModelEv
fadd dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 024h]
fst dword ptr [esp + 02Ch]
mov eax, dword ptr [esi + 014h]
test eax, eax
fld dword ptr [esp + 028h]
je short loc_43216e
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [esi + 014h]
fstp dword ptr [edx + 034h]
mov eax, dword ptr [esi + 014h]
fstp dword ptr [eax + 038h]
jmp short loc_432177
loc_43216e:
fstp dword ptr [esi + 8]
mov dword ptr [esi + 4], ecx
fstp dword ptr [esi + 0Ch]
loc_432177:
mov bl, byte ptr [esp + 030h]
test bl, bl
jne short loc_43219e
mov eax, dword ptr [esi + 0590h]
test eax, eax
je short loc_432197
cmp eax, 9
jne short loc_43219e
mov ecx, esi
call near ptr _ZN5CBike19PlaceOnRoadProperlyEv
jmp short loc_43219e
loc_432197:
mov ecx, esi
call near ptr _ZN11CAutomobile19PlaceOnRoadProperlyEv
loc_43219e:
cmp dword ptr [esi + 0590h], 6
jne short loc_4321ae
or byte ptr [esi + 05B9h], 1
loc_4321ae:
lea edx, [esp + 024h]
push esi
push edx
call near ptr _ZN11CTheScripts26ClearSpaceForMissionEntityERK7CVectorP7CEntity
mov al, byte ptr [esi + 036h]
mov cl, byte ptr [esi + 0428h]
and al, 7
or al, 020h
or cl, 8
push esi
mov byte ptr [esi + 036h], al
mov byte ptr [esi + 0428h], cl
call near ptr _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle
mov dl, byte ptr [esi + 0428h]
mov cl, byte ptr [esi + 042Ah]
and dl, 0EFh
or cl, 2
add esp, 0Ch
test bl, bl
mov byte ptr [esi + 03BAh], 0
mov byte ptr [esi + 03BBh], 0
mov byte ptr [esi + 03B9h], 0
mov dword ptr [esi + 03C8h], 041500000h
mov byte ptr [esi + 03D0h], 0Dh
mov byte ptr [esi + 03B7h], 0
mov byte ptr [esi + 03B8h], 0
mov byte ptr [esi + 0428h], dl
mov byte ptr [esi + 042Ah], cl
je short loc_432238
or dword ptr [esi + 01Ch], 040000h
loc_432238:
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
test bl, bl
je short loc_43227b
mov edi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [edi]
mov ecx, esi
sub ecx, edx
mov eax, 06572EC3h
imul ecx
mov eax, dword ptr [edi + 4]
sar edx, 6
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
movzx ecx, byte ptr [eax + edx*1]
shl edx, 8
add ecx, edx
push 1
push ecx
mov ecx, offset _ZN11CTheScripts14MissionCleanUpE
call near ptr _ZN15CMissionCleanup15AddEntityToListEih
loc_43227b:
mov eax, dword ptr [esi + 0594h]
cmp eax, 3
je short loc_432297
cmp eax, 4
je short loc_432297
cmp eax, 6
je short loc_432297
or byte ptr [esi + 03DCh], 1
loc_432297:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
