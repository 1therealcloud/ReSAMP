.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPedEnteredMyVehicle__ctor:near
extern CEventPedEnteredMyVehicle__dtor:near
extern CMentalState?Process:near
extern MI_ESCALATORSTEP:byte
extern MI_ESCALATORSTEP8:byte
extern _Z13FindPlayerPedi:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN11CEventInAirC2Ev:near
extern _ZN11CEventInAirD2Ev:near
extern _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN15CEventAreaCodesC2EP4CPed:near
extern _ZN15CEventAreaCodesD2Ev:near
extern _ZN20CPedGeometryAnalyser7IsInAirERK4CPed:near
extern _ZN6CEventC2Ev:near
extern _ZN6CEventD2Ev:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CWeapon19GenerateDamageEventEP4CPedP7CEntity11eWeaponTypei14ePedPieceTypesi:near
extern _ZNK12CTaskManager14FindTaskByTypeEii:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZTV15CEventEscalator:byte
extern _eh_handler_607e30:near
extern _vmt_CEvent_86CCC0:byte
extern dummy_4B8CA0:near
extern fZero:byte
extern sub_4ab5e0:near
extern sub_6008a0:near
extern sub_603720:near
extern sub_603e70:near
extern sub_6060a0:near
extern sub_606580:near
extern sub_606890:near
extern sub_607d80:near
extern unk_c0b038:byte
public _ZN13CEventScanner13ScanForEventsER4CPed
public loc_607eef
public loc_607f25
public loc_607f50
public loc_607f5a
public loc_607fc8
public loc_607fd7
public loc_607ff0
public loc_608050
public loc_6080af
public loc_6080b2
public loc_6080d6
public loc_608114
public loc_6081a4
public loc_608231
public loc_60823e
public loc_608241
.text segment byte public use32 'CODE'
_ZN13CEventScanner13ScanForEventsER4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_607e30
push eax
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr fs:[0], esp
sub esp, 064h
push ebp
mov ebp, ecx
cmp eax, dword ptr [ebp]
jbe near ptr loc_608241
push ebx
push esi
mov esi, dword ptr [esp + 080h]
push edi
mov edi, dword ptr [esi + 047Ch]
push 010h
lea ecx, [edi + 0E0h]
push ecx
push esi
lea ecx, [ebp + 4]
call near ptr sub_603720
mov eax, dword ptr [edi + 0170h]
push eax
push esi
lea ecx, [esp + 08Ch]
call near ptr sub_606580
push esi
lea ecx, [ebp + 010h]
call near ptr sub_606890
push 010h
lea ebx, [edi + 0130h]
push ebx
push esi
lea ecx, [ebp + 0ACh]
call near ptr sub_607d80
push esi
lea ecx, [ebp + 01Ch]
call near ptr sub_6060a0
push esi
lea ecx, [ebp + 0C8h]
call near ptr sub_603e70
lea ecx, [edi + 0174h]
push esi
call near ptr sub_6008a0
test byte ptr [esi + 046Ch], 1
jne short loc_607f25
mov eax, dword ptr [esi + 046Ch]
test ah, 2
jne short loc_607eef
push esi
call near ptr _ZN20CPedGeometryAnalyser7IsInAirERK4CPed
add esp, 4
test al, al
je short loc_607f25
loc_607eef:
lea ecx, [esp + 010h]
call near ptr _ZN11CEventInAirC2Ev
push 0
lea edx, [esp + 014h]
push edx
lea ecx, [edi + 068h]
mov dword ptr [esp + 084h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 010h]
mov dword ptr [esp + 07Ch], 0FFFFFFFFh
call near ptr _ZN11CEventInAirD2Ev
jmp short loc_607f5a
loc_607f25:
mov eax, dword ptr [esi + 046Ch]
test ah, 2
je short loc_607f5a
lea ecx, [edi + 038h]
call near ptr dummy_4B8CA0
test eax, eax
je short loc_607f50
lea ecx, [edi + 038h]
call near ptr dummy_4B8CA0
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 4]
cmp eax, 021h
je short loc_607f5a
loc_607f50:
and dword ptr [esi + 046Ch], 0FFFFFDFFh
loc_607f5a:
mov eax, dword ptr [esi + 0730h]
test eax, eax
je near ptr loc_607ff0
lea ecx, [esp + 010h]
call near ptr _ZN6CEventC2Ev
mov dword ptr [esp + 010h], offset _vmt_CEvent_86CCC0
mov ecx, esi
mov dword ptr [esp + 07Ch], 1
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_607fc8
lea ecx, [edi + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
test eax, eax
je short loc_607fc8
mov edx, dword ptr [eax]
lea ecx, [esp + 010h]
push ecx
push 1
push esi
mov ecx, eax
call dword ptr [edx + 018h]
test al, al
jne short loc_607fc8
mov edx, dword ptr [esi + 0730h]
mov eax, dword ptr [edx + 014h]
push 0
push 3
push 5
push 025h
push eax
push esi
call near ptr _ZN7CWeapon19GenerateDamageEventEP4CPedP7CEntity11eWeaponTypei14ePedPieceTypesi
add esp, 018h
jmp short loc_607fd7
loc_607fc8:
push 0
lea ecx, [esp + 014h]
push ecx
lea ecx, [edi + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
loc_607fd7:
lea ecx, [esp + 010h]
mov dword ptr [esp + 07Ch], 0FFFFFFFFh
mov dword ptr [esp + 010h], offset _vmt_CEvent_86CCC0
call near ptr _ZN6CEventD2Ev
loc_607ff0:
push 010h
push ebx
push esi
lea ecx, [ebp + 0BCh]
call near ptr CMentalState?Process
mov eax, dword ptr [esi + 047Ch]
lea edi, [eax + 4]
push 03E8h
push 4
mov ecx, edi
call near ptr _ZNK12CTaskManager14FindTaskByTypeEii
test eax, eax
jne short loc_608050
push 03E8h
push 3
mov ecx, edi
call near ptr _ZNK12CTaskManager14FindTaskByTypeEii
test eax, eax
jne short loc_608050
push 03E8h
push 1
mov ecx, edi
call near ptr _ZNK12CTaskManager14FindTaskByTypeEii
test eax, eax
jne short loc_608050
push 03E8h
push 2
mov ecx, edi
call near ptr _ZNK12CTaskManager14FindTaskByTypeEii
test eax, eax
je short loc_6080af
loc_608050:
mov eax, dword ptr [eax + 010h]
test eax, eax
je short loc_6080af
mov edi, dword ptr [eax + 0584h]
test edi, edi
je short loc_6080af
mov ecx, dword ptr [esi + 0584h]
test ecx, ecx
je short loc_6080af
mov dl, byte ptr [edi + 02Fh]
cmp dl, byte ptr [ecx + 02Fh]
je short loc_6080af
push eax
lea ecx, [esp + 014h]
call near ptr _ZN15CEventAreaCodesC2EP4CPed
mov eax, dword ptr [esi + 047Ch]
push 0
lea edx, [esp + 014h]
push edx
lea ecx, [eax + 068h]
mov dword ptr [esp + 084h], 2
call near ptr _ZN11CEventGroup3AddER6CEventb
or ebx, 0FFFFFFFFh
lea ecx, [esp + 010h]
mov dword ptr [esp + 07Ch], ebx
call near ptr _ZN15CEventAreaCodesD2Ev
jmp short loc_6080b2
loc_6080af:
or ebx, 0FFFFFFFFh
loc_6080b2:
mov eax, dword ptr [esi + 0584h]
test eax, eax
je short loc_608114
movsx eax, word ptr [eax + 022h]
movzx ecx, word ptr ds:[MI_ESCALATORSTEP]
cmp ecx, eax
je short loc_6080d6
movzx edx, word ptr ds:[MI_ESCALATORSTEP8]
cmp edx, eax
jne short loc_608114
loc_6080d6:
lea ecx, [esp + 010h]
call near ptr _ZN6CEventC2Ev
mov dword ptr [esp + 010h], offset _ZTV15CEventEscalator
mov eax, dword ptr [esi + 047Ch]
push 0
lea ecx, [esp + 014h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 084h], 3
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 010h]
mov dword ptr [esp + 07Ch], ebx
call near ptr _ZN6CEventD2Ev
loc_608114:
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je near ptr loc_6081a4
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_6081a4
cmp dword ptr [eax + 0590h], 5
jne short loc_6081a4
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_6081a4
mov edi, dword ptr [esi + 058Ch]
push ebx
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0584h]
add esp, 4
cmp ecx, edi
jne short loc_6081a4
push 0Ah
push edi
push ebx
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
lea ecx, [esp + 01Ch]
call near ptr CEventPedEnteredMyVehicle__ctor
mov eax, dword ptr [esi + 047Ch]
push 0
lea edx, [esp + 014h]
push edx
lea ecx, [eax + 068h]
mov dword ptr [esp + 084h], 4
mov word ptr [esp + 026h], 02C2h
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 010h]
mov dword ptr [esp + 07Ch], ebx
call near ptr CEventPedEnteredMyVehicle__dtor
loc_6081a4:
fld dword ptr [esi + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp near ptr loc_60823e
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_60823e
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr ds:[unk_c0b038]
jbe short loc_60823e
push 0
push 0
push 0
push 3
push 037h
push 0
push 0
lea ecx, [esp + 04Ch]
call near ptr _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb
mov eax, dword ptr [esi + 047Ch]
lea ecx, [esp + 030h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 080h], 5
call near ptr sub_4ab5e0
test al, al
jne short loc_608231
push 0
push 3
push 0Ah
push 036h
push 0
push esi
call near ptr _ZN7CWeapon19GenerateDamageEventEP4CPedP7CEntity11eWeaponTypei14ePedPieceTypesi
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add esp, 018h
add edx, 07D0h
mov dword ptr ds:[unk_c0b038], edx
loc_608231:
lea ecx, [esp + 030h]
mov dword ptr [esp + 07Ch], ebx
call near ptr _ZN12CEventDamageD2Ev
loc_60823e:
pop edi
pop esi
pop ebx
loc_608241:
mov ecx, dword ptr [esp + 068h]
pop ebp
mov dword ptr fs:[0], ecx
add esp, 070h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
