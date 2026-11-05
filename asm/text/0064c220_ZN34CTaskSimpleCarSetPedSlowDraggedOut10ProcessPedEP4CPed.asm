.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__IsRoomForPedToLeaveCar:near
extern CPed__RestartNonPartialAnims:near
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
extern _ZN23CTaskSimplePlayerOnFootC2Ev:near
extern _ZN4CPed31ReplaceWeaponWhenExitingVehicleEv:near
extern _ZN5CTasknwEj:near
extern _ZN8CVehicle12RemoveDriverEb:near
extern _ZN8CVehicle15RemovePassengerEP4CPed:near
extern _ZN8CVehicle22ChangeLawEnforcerStateEh:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle23IsLawEnforcementVehicleEv:near
extern _eh_handler_64c220:near
extern nullsub_43:near
extern sub_5e0820:near
extern sub_5e52e0:near
extern sub_616920:near
extern sub_64e550:near
extern sub_673d00:near
extern sub_6e3d10:near
extern unk_c18c3c:byte
extern unk_c18c40:byte
extern unk_c18c44:byte
public _ZN34CTaskSimpleCarSetPedSlowDraggedOut10ProcessPedEP4CPed
public loc_64c293
public loc_64c2b4
public loc_64c2c5
public loc_64c2d0
public loc_64c2e7
public loc_64c327
public loc_64c35c
public loc_64c35e
public loc_64c371
public loc_64c383
public loc_64c3db
public loc_64c3dd
public loc_64c45a
public loc_64c45d
public loc_64c4dd
public loc_64c4f2
public loc_64c508
public loc_64c50b
public loc_64c547
public loc_64c56b
.text segment byte public use32 'CODE'
_ZN34CTaskSimpleCarSetPedSlowDraggedOut10ProcessPedEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_64c220
push eax
mov dword ptr fs:[0], esp
sub esp, 030h
push esi
mov esi, dword ptr [esp + 044h]
mov eax, dword ptr [esi + 058Ch]
test eax, eax
push edi
mov edi, ecx
je near ptr loc_64c56b
mov eax, dword ptr [edi + 8]
test eax, eax
je near ptr loc_64c56b
mov ecx, dword ptr [edi + 0Ch]
push ebx
push ebp
mov ebx, 1
push ebx
push ecx
push eax
call near ptr sub_64e550
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx + 0460h]
add esp, 0Ch
cmp eax, esi
jne short loc_64c2b4
push ebx
call near ptr _ZN8CVehicle12RemoveDriverEb
mov eax, dword ptr [edi + 8]
cmp dword ptr [eax + 04F8h], 5
jne short loc_64c293
mov dword ptr [eax + 04F8h], ebx
loc_64c293:
cmp dword ptr [esi + 0598h], 6
jne short loc_64c2e7
mov ecx, dword ptr [edi + 8]
call near ptr _ZNK8CVehicle23IsLawEnforcementVehicleEv
test al, al
je short loc_64c2e7
mov ecx, dword ptr [edi + 8]
push 0
call near ptr _ZN8CVehicle22ChangeLawEnforcerStateEh
jmp short loc_64c2e7
loc_64c2b4:
mov al, byte ptr [ecx + 0488h]
xor ebp, ebp
test al, al
jbe short loc_64c2e7
mov ebx, 0464h
loc_64c2c5:
cmp dword ptr [ebx + ecx*1], esi
jne short loc_64c2d0
push esi
call near ptr _ZN8CVehicle15RemovePassengerEP4CPed
loc_64c2d0:
mov ecx, dword ptr [edi + 8]
movzx edx, byte ptr [ecx + 0488h]
inc ebp
add ebx, 4
cmp ebp, edx
jl short loc_64c2c5
mov ebx, 1
loc_64c2e7:
mov edx, dword ptr [esi + 046Ch]
and edx, 0FFFFFEFFh
mov ecx, esi
mov dword ptr [esi + 046Ch], edx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_64c327
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 050h], eax
test eax, eax
mov dword ptr [esp + 048h], 0
je short loc_64c35c
mov ecx, eax
call near ptr _ZN23CTaskSimplePlayerOnFootC2Ev
jmp short loc_64c35e
loc_64c327:
cmp byte ptr [esi + 0484h], 2
jne short loc_64c371
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 050h], eax
test eax, eax
mov dword ptr [esp + 048h], ebx
je short loc_64c35c
push 041000000h
push 0
push ebx
push 0F423Fh
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_64c35e
loc_64c35c:
xor eax, eax
loc_64c35e:
mov ecx, dword ptr [esi + 047Ch]
mov dword ptr [esp + 048h], 0FFFFFFFFh
add ecx, 4
jmp short loc_64c383
loc_64c371:
mov ebp, dword ptr [esi + 047Ch]
push esi
call near ptr sub_673d00
add esp, 4
lea ecx, [ebp + 4]
loc_64c383:
push 0
push 4
push eax
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
mov ecx, esi
call near ptr CPed__RestartNonPartialAnims
mov edx, dword ptr [esi + 01Ch]
or edx, ebx
mov ecx, esi
mov dword ptr [esi + 01Ch], edx
call near ptr nullsub_43
mov ecx, esi
call near ptr _ZN4CPed31ReplaceWeaponWhenExitingVehicleEv
mov eax, dword ptr ds:[unk_c18c3c]
mov ecx, dword ptr ds:[unk_c18c40]
mov edx, dword ptr ds:[unk_c18c44]
mov ebp, dword ptr [esi + 014h]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [edi + 0Ch]
cmp eax, 8
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 030h], edx
je short loc_64c3db
cmp eax, 9
je short loc_64c3db
push 5
jmp short loc_64c3dd
loc_64c3db:
push 6
loc_64c3dd:
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [ecx + 0384h]
movzx ecx, byte ptr [edx + 0DEh]
imul ecx, ecx, 094h
lea eax, [esp + 038h]
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
push eax
call near ptr sub_6e3d10
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [esp + 01Ch], eax
fld dword ptr [esp + 01Ch]
mov dword ptr [esp + 020h], ecx
fsub dword ptr [esp + 028h]
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 014h]
fstp dword ptr [esp + 020h]
push ebp
fld dword ptr [esp + 028h]
mov dword ptr [esp + 02Ch], edx
fsub dword ptr [esp + 034h]
push ecx
mov dword ptr [esp + 030h], 0
fstp dword ptr [esp + 02Ch]
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov eax, dword ptr [esi + 014h]
add esp, 0Ch
test eax, eax
je short loc_64c45a
add eax, 030h
jmp short loc_64c45d
loc_64c45a:
lea eax, [esi + 4]
loc_64c45d:
fld dword ptr [esp + 010h]
lea edx, [esp + 010h]
fadd dword ptr [eax]
push edx
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 01Ch]
call near ptr sub_616920
fld dword ptr [esp + 01Ch]
mov dword ptr [esp + 02Ch], 0
mov ecx, dword ptr [esp + 02Ch]
fld dword ptr [esp + 018h]
lea eax, [esi + 044h]
mov dword ptr [eax], ecx
mov dword ptr [esp + 030h], 0
mov edx, dword ptr [esp + 030h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 034h], 0
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esi + 014h]
add esp, 4
test eax, eax
je short loc_64c4dd
mov dword ptr [eax + 030h], edx
mov eax, dword ptr [esi + 014h]
fstp dword ptr [eax + 034h]
mov ecx, dword ptr [esi + 014h]
fstp dword ptr [ecx + 038h]
jmp short loc_64c4f2
loc_64c4dd:
mov eax, dword ptr [esp + 014h]
fstp st(0)
mov ecx, dword ptr [esp + 018h]
fstp st(0)
mov dword ptr [esi + 4], edx
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], ecx
loc_64c4f2:
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_64c508
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
jmp short loc_64c50b
loc_64c508:
fld dword ptr [ecx + 010h]
loc_64c50b:
fst dword ptr [esi + 055Ch]
mov ecx, esi
fstp dword ptr [esi + 0558h]
call near ptr sub_5e52e0
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [edi + 8]
lea edx, [esp + 01Ch]
push edx
push eax
push ecx
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
jne short loc_64c547
mov edx, dword ptr [edi + 8]
mov eax, dword ptr [edi + 0Ch]
push ebx
push edx
push eax
mov ecx, esi
call near ptr sub_5e0820
loc_64c547:
mov eax, dword ptr [esi + 0474h]
mov edx, dword ptr [esi]
or eax, 8
mov ecx, esi
mov dword ptr [esi + 0474h], eax
mov dword ptr [esi + 0530h], ebx
mov dword ptr [esi + 0538h], ebx
call dword ptr [edx + 05Ch]
pop ebp
pop ebx
loc_64c56b:
mov ecx, dword ptr [esp + 038h]
pop edi
mov al, 1
pop esi
mov dword ptr fs:[0], ecx
add esp, 03Ch
ret 4
.text ends
end
