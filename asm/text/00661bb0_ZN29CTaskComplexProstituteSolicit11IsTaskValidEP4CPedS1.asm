.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _Z13FindPlayerPedi:near
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN11CTheScripts18IsPlayerOnAMissionEv:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK8CVehicle11IsOnItsSideEv:near
extern _ZNK8CVehicle12IsUpsideDownEv:near
extern _ZNK8CVehicle20GetVehicleAppearanceEv:near
extern unk_86f840:byte
public _ZN29CTaskComplexProstituteSolicit11IsTaskValidEP4CPedS1_
public loc_661c19
public loc_661c95
public loc_661ca7
public loc_661cb0
public loc_661cda
public loc_661ce6
public loc_661ce9
public loc_661d28
.text segment byte public use32 'CODE'
_ZN29CTaskComplexProstituteSolicit11IsTaskValidEP4CPedS1_:
sub esp, 0Ch
push esi
push edi
push -1
call near ptr _Z13FindPlayerPedi
mov esi, dword ptr [esp + 020h]
add esp, 4
cmp eax, esi
jne near ptr loc_661d28
test esi, esi
je near ptr loc_661d28
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je near ptr loc_661d28
mov ecx, dword ptr [esi + 058Ch]
test ecx, ecx
je near ptr loc_661d28
test byte ptr [esi + 0474h], 040h
jne near ptr loc_661d28
mov eax, dword ptr [esi + 0480h]
mov eax, dword ptr [eax + 0A4h]
test eax, eax
mov edi, dword ptr [esp + 018h]
je short loc_661c19
cmp eax, edi
jne near ptr loc_661d28
loc_661c19:
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 1
jne near ptr loc_661d28
mov ecx, dword ptr [esi + 058Ch]
call near ptr _ZNK8CVehicle12IsUpsideDownEv
test al, al
jne near ptr loc_661d28
mov ecx, dword ptr [esi + 058Ch]
call near ptr _ZNK8CVehicle11IsOnItsSideEv
test al, al
jne near ptr loc_661d28
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 02C5h
jne near ptr loc_661d28
mov ecx, dword ptr [esi + 058Ch]
cmp dword ptr [ecx + 0460h], esi
jne near ptr loc_661d28
mov eax, dword ptr [edi + 058Ch]
test eax, eax
je short loc_661c95
cmp eax, ecx
jne near ptr loc_661d28
test eax, eax
jne short loc_661ca7
loc_661c95:
mov dl, byte ptr [ecx + 0484h]
test dl, dl
jne near ptr loc_661d28
test eax, eax
je short loc_661cb0
loc_661ca7:
cmp byte ptr [eax + 0484h], 1
jne short loc_661d28
loc_661cb0:
cmp byte ptr [ecx + 0488h], 1
jb short loc_661d28
mov eax, dword ptr [ecx + 0384h]
mov ecx, dword ptr [eax + 0CCh]
shr ecx, 9
test cl, 1
jne short loc_661d28
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_661cda
lea ecx, [edi + 4]
loc_661cda:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_661ce6
add eax, 030h
jmp short loc_661ce9
loc_661ce6:
lea eax, [esi + 4]
loc_661ce9:
push ecx
push eax
lea edx, [esp + 010h]
push edx
call near ptr CVector__Sub
add esp, 0Ch
lea ecx, [esp + 8]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_86f840]
fnstsw ax
test ah, 041h
je short loc_661d28
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
jne short loc_661d28
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
jne short loc_661d28
pop edi
mov al, 1
pop esi
add esp, 0Ch
ret
loc_661d28:
pop edi
xor al, al
pop esi
add esp, 0Ch
ret
.text ends
end
