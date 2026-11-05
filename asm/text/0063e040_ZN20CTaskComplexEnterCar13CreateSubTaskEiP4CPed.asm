.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexFallAndGetUp__ctor:near
extern CTaskComplexGoToCarDoorAndStandStill__ctor:near
extern CTaskSimpleCarAlign__ctor:near
extern CTaskSimpleCarCloseDoorFromInside__ctor:near
extern CTaskSimpleCarCloseDoorFromOutside__ctor:near
extern CTaskSimpleCarGetIn__constructor:near
extern CTaskSimpleCarOpenDoorFromOutside__ctor:near
extern CTaskSimpleCarOpenLockedDoorFromOutside__ctor:near
extern CTaskSimpleCarSetPedInVehicle__ctor:near
extern CTaskSimpleCarShuffle__ctor:near
extern CTaskSimpleCarSlowDragPedOut__ctor:near
extern CTaskSimpleWaitUntilPedIsOutCar__ctor:near
extern CTask_86E7D0__constructor:near
extern CTask_86ECE4__constructor:near
extern CTask_86EDBC__constructor:near
extern TheText:byte
extern _CEvent_86E6B0__constructor:near
extern _Z13FindPlayerPedi:near
extern _Z19GetEventGlobalGroupv:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN10CPlayerPed39bHasDisplayedPlayerQuitEnterCarHelpTextE:byte
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN14CDamageManager13SetDoorStatusEij:near
extern _ZN15CTaskSimpleNoneC2Ev:near
extern _ZN16CEventGroupEventC2EP4CPedP6CEvent:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN23CEventCopCarBeingStolenC2EP4CPedP8CVehicle:near
extern _ZN23CEventCopCarBeingStolenD2Ev:near
extern _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib:near
extern _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei:near
extern _ZN30CTaskSimpleCarSetPedInAsDriverC2EP8CVehicleP28CTaskUtilityLineUpPedWithCar:near
extern _ZN4CHud14SetHelpMessageEPcbbb:near
extern _ZN5CTasknwEj:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CEventnwEj:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN8CVehicle19ClearGettingInFlagsEh:near
extern _ZNK14CDamageManager13GetDoorStatusEi:near
extern _ZNK19CPedGroupMembership8IsLeaderEPK4CPed:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle23IsLawEnforcementVehicleEv:near
extern __ftol2:near
extern _eh_handler_63e040:near
extern aJck_hlp:byte
extern fMinusOne:byte
extern fZero:byte
extern sub_56da80:near
extern sub_6479b0:near
extern unk_86ec30:byte
extern unk_86ec34:byte
extern unk_86ec38:byte
extern unk_86ec3c:byte
public _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
public loc_63e0d8
public loc_63e102
public loc_63e13a
public loc_63e165
public loc_63e167
public loc_63e1a1
public loc_63e1b4
public loc_63e1c9
public loc_63e24f
public loc_63e27a
public loc_63e2b8
public loc_63e2f2
public loc_63e31e
public loc_63e333
public loc_63e391
public loc_63e3cb
public loc_63e40f
public loc_63e445
public loc_63e47b
public loc_63e4b1
public loc_63e4d7
public loc_63e50d
public loc_63e543
public loc_63e579
public loc_63e5ab
public loc_63e5e1
public loc_63e617
public loc_63e64b
public loc_63e6a8
public loc_63e70e
public loc_63e767
public loc_63e769
public loc_63e7a2
public loc_63e7f6
public loc_63e846
public loc_63e897
public loc_63e8c7
public loc_63e903
public loc_63e941
public loc_63e943
public def_63E32C
public jpt_63E32C
public jpt_63E4D0
.text segment byte public use32 'CODE'
_ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed:
push -1
push offset _eh_handler_63e040
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 02Ch
mov eax, dword ptr [esp + 03Ch]
push ebp
push esi
xor ebp, ebp
cmp eax, 0325h
push edi
mov esi, ecx
mov dword ptr [esp + 0Ch], ebp
db 0Fh,08Fh,03Fh,04h,00h,00h ; jg 0x63e4b1
db 0Fh,084h,03h,04h,00h,00h ; je 0x63e47b
cmp eax, 02CFh
jg near ptr loc_63e31e
je near ptr loc_63e2f2
cmp eax, 0D0h
jg near ptr loc_63e27a
je short loc_63e102
sub eax, 0C8h
je short loc_63e0d8
sub eax, 3
db 0Fh,085h,0A1h,08h,00h,00h ; jne 0x63e947
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 3
db 0Fh,084h,07Dh,08h,00h,00h ; je 0x63e941
push 041000000h
push ebp
push ebp
push ebp
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
db 0E9h,06Bh,08h,00h,00h ; jmp 0x63e943
loc_63e0d8:
push 8
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 018h
db 0Fh,084h,04Bh,08h,00h,00h ; je 0x63e941
mov ecx, eax
call near ptr _ZN15CTaskSimpleNoneC2Ev
db 0E9h,041h,08h,00h,00h ; jmp 0x63e943
loc_63e102:
mov eax, dword ptr [esi + 014h]
cmp eax, 0Ah
je short loc_63e13a
cmp eax, 0Bh
je short loc_63e13a
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 048h], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 012h
je short loc_63e165
push 07D0h
push ebp
push 019h
mov ecx, eax
call near ptr CTaskComplexFallAndGetUp__ctor
jmp short loc_63e167
loc_63e13a:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 048h], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 011h
je short loc_63e165
push 07D0h
push ebp
push 01Bh
mov ecx, eax
call near ptr CTaskComplexFallAndGetUp__ctor
jmp short loc_63e167
loc_63e165:
xor eax, eax
loc_63e167:
push -1
mov dword ptr [esp + 044h], 0FFFFFFFFh
mov dword ptr [esp + 010h], eax
call near ptr _Z13FindPlayerPedi
mov edi, dword ptr [esp + 050h]
add esp, 4
cmp eax, edi
jne short loc_63e1a1
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
mov eax, dword ptr [esi + 0Ch]
imul ecx, ecx, 0190h
push eax
add ecx, offset _ZN6CWorld7PlayersE
call near ptr sub_56da80
loc_63e1a1:
cmp edi, ebp
je short loc_63e1b4
mov eax, dword ptr [edi + 046Ch]
test ah, 1
jne short loc_63e1b4
or dword ptr [edi + 01Ch], 1
loc_63e1b4:
mov eax, dword ptr [esi + 0Ch]
cmp eax, ebp
je short loc_63e1c9
mov ecx, dword ptr [esi + 014h]
push ecx
push eax
push edi
call near ptr sub_6479b0
add esp, 0Ch
loc_63e1c9:
mov eax, dword ptr [esi + 0Ch]
cmp eax, ebp
db 0Fh,084h,073h,07h,00h,00h ; je 0x63e947
mov cl, byte ptr [eax + 0485h]
mov dl, byte ptr [esi + 028h]
sub cl, dl
mov byte ptr [eax + 0485h], cl
mov ecx, dword ptr [esi + 0Ch]
xor eax, eax
mov al, byte ptr [esi + 044h]
mov byte ptr [esi + 028h], 0
push eax
call near ptr _ZN8CVehicle19ClearGettingInFlagsEh
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [esi + 014h]
mov byte ptr [esi + 044h], 0
mov edx, dword ptr [ecx]
push eax
call dword ptr [edx + 094h]
test al, al
db 0Fh,085h,035h,07h,00h,00h ; jne 0x63e947
mov eax, dword ptr [esi + 0Ch]
cmp dword ptr [eax + 0590h], ebp
db 0Fh,085h,026h,07h,00h,00h ; jne 0x63e947
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [eax + 05A0h]
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
test eax, eax
je short loc_63e24f
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
push edx
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
cmp eax, 2
db 0Fh,085h,0F8h,06h,00h,00h ; jne 0x63e947
loc_63e24f:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
push eax
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
mov ecx, dword ptr [esi + 014h]
inc eax
push eax
push ecx
mov ecx, dword ptr [esi + 0Ch]
add ecx, 05A0h
call near ptr _ZN14CDamageManager13SetDoorStatusEij
db 0E9h,0CDh,06h,00h,00h ; jmp 0x63e947
loc_63e27a:
sub eax, 02C0h
je short loc_63e2b8
sub eax, 0Bh
db 0Fh,085h,0BDh,06h,00h,00h ; jne 0x63e947
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 010h
db 0Fh,084h,099h,06h,00h,00h ; je 0x63e941
mov edx, dword ptr [esi + 0Ch]
push edx
mov ecx, eax
call near ptr CTask_86E7D0__constructor
db 0E9h,08Bh,06h,00h,00h ; jmp 0x63e943
loc_63e2b8:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 048h], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 1
db 0Fh,084h,06Bh,06h,00h,00h ; je 0x63e941
mov ecx, dword ptr [esp + 04Ch]
mov edx, dword ptr [ecx + 058Ch]
push ebp
push 1
push ebp
push ebp
push edx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
db 0E9h,051h,06h,00h,00h ; jmp 0x63e943
loc_63e2f2:
push 070h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], ebp
db 0Fh,084h,035h,06h,00h,00h ; je 0x63e941
mov ecx, dword ptr [esi + 0Ch]
push -1
push ecx
mov ecx, eax
call near ptr _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei
db 0E9h,025h,06h,00h,00h ; jmp 0x63e943
loc_63e31e:
add eax, 0FFFFFCE0h
cmp eax, 4
db 0Fh,087h,01Bh,06h,00h,00h ; ja 0x63e947
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x63e960]
dd offset jpt_63E32C
loc_63e333:
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 2
db 0Fh,084h,0F0h,05h,00h,00h ; je 0x63e941
mov edx, dword ptr ds:[unk_86ec3c]
mov ecx, dword ptr ds:[unk_86ec38]
push edx
mov edx, dword ptr ds:[unk_86ec34]
push ecx
mov ecx, dword ptr ds:[unk_86ec30]
push edx
mov edx, dword ptr [esi + 01Ch]
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + 010h]
push edx
mov edx, dword ptr [esi + 024h]
and ecx, 0FFFFFF01h
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskComplexGoToCarDoorAndStandStill__ctor
db 0E9h,0B2h,05h,00h,00h ; jmp 0x63e943
loc_63e391:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 5
db 0Fh,084h,092h,05h,00h,00h ; je 0x63e941
mov edx, dword ptr [esi + 038h]
mov ecx, dword ptr [esi + 014h]
push edx
push ecx
mov ecx, dword ptr [esi + 0Ch]
lea edx, [esi + 02Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleCarAlign__ctor
db 0E9h,078h,05h,00h,00h ; jmp 0x63e943
loc_63e3cb:
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 6
db 0Fh,084h,058h,05h,00h,00h ; je 0x63e941
mov ecx, dword ptr [esi + 038h]
xor edx, edx
mov dl, byte ptr [esi + 010h]
shr dl, 1
and edx, 0FFFFFF01h
push edx
mov edx, dword ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleCarOpenDoorFromOutside__ctor
db 0E9h,034h,05h,00h,00h ; jmp 0x63e943
loc_63e40f:
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 7
db 0Fh,084h,014h,05h,00h,00h ; je 0x63e941
mov edx, dword ptr [esi + 038h]
mov ecx, dword ptr [esi + 014h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleCarOpenLockedDoorFromOutside__ctor
db 0E9h,0FEh,04h,00h,00h ; jmp 0x63e943
loc_63e445:
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 8
db 0Fh,084h,0DEh,04h,00h,00h ; je 0x63e941
mov ecx, dword ptr [esi + 038h]
mov edx, dword ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTask_86ECE4__constructor
db 0E9h,0C8h,04h,00h,00h ; jmp 0x63e943
loc_63e47b:
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 0Bh
db 0Fh,084h,0A8h,04h,00h,00h ; je 0x63e941
mov edx, dword ptr [esi + 038h]
mov ecx, dword ptr [esi + 014h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleCarCloseDoorFromInside__ctor
db 0E9h,092h,04h,00h,00h ; jmp 0x63e943
loc_63e4b1:
cmp eax, 0330h
db 0Fh,08Fh,08Fh,01h,00h,00h ; jg 0x63e64b
db 0Fh,084h,055h,01h,00h,00h ; je 0x63e617
add eax, 0FFFFFCDAh
cmp eax, 6
db 0Fh,087h,077h,04h,00h,00h ; ja 0x63e947
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x63e974]
dd offset jpt_63E4D0
loc_63e4d7:
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 4
je near ptr loc_63e941
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTask_86EDBC__constructor
jmp near ptr loc_63e943
loc_63e50d:
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 0Ah
je near ptr loc_63e941
mov edx, dword ptr [esi + 038h]
mov ecx, dword ptr [esi + 014h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleCarGetIn__constructor
jmp near ptr loc_63e943
loc_63e543:
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 0Ch
je near ptr loc_63e941
mov ecx, dword ptr [esi + 038h]
mov edx, dword ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleCarShuffle__ctor
jmp near ptr loc_63e943
loc_63e579:
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 0Dh
je near ptr loc_63e941
mov edx, dword ptr [esi + 038h]
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN30CTaskSimpleCarSetPedInAsDriverC2EP8CVehicleP28CTaskUtilityLineUpPedWithCar
jmp near ptr loc_63e943
loc_63e5ab:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 0Eh
je near ptr loc_63e941
mov edx, dword ptr [esi + 038h]
mov ecx, dword ptr [esi + 014h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleCarSetPedInVehicle__ctor
jmp near ptr loc_63e943
loc_63e5e1:
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 014h
je near ptr loc_63e941
mov ecx, dword ptr [esi + 038h]
mov edx, dword ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleCarCloseDoorFromOutside__ctor
jmp near ptr loc_63e943
loc_63e617:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 0Fh
je near ptr loc_63e941
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
push 1
push edx
push ecx
mov ecx, eax
call near ptr _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib
jmp near ptr loc_63e943
loc_63e64b:
sub eax, 0334h
je near ptr loc_63e8c7
sub eax, 9
je near ptr loc_63e846
sub eax, 01D9h
jne near ptr def_63E32C
mov edi, dword ptr [esp + 04Ch]
cmp edi, ebp
mov dword ptr [esp + 0Ch], ebp
je near ptr def_63E32C
mov eax, dword ptr [edi + 046Ch]
test ah, 1
jne short loc_63e6a8
test byte ptr [edi + 01Ch], 1
jne short loc_63e6a8
or dword ptr [edi + 01Ch], 1
mov eax, dword ptr [esi + 0Ch]
cmp eax, ebp
je short loc_63e6a8
mov ecx, dword ptr [esi + 014h]
cmp ecx, ebp
je short loc_63e6a8
push ecx
push eax
push edi
call near ptr sub_6479b0
add esp, 0Ch
loc_63e6a8:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_63e70e
mov ecx, dword ptr [esi + 0Ch]
cmp ecx, ebp
je short loc_63e70e
call near ptr _ZNK8CVehicle23IsLawEnforcementVehicleEv
test al, al
je short loc_63e70e
mov al, byte ptr [esi + 010h]
test al, 1
je short loc_63e70e
test al, 6
jne short loc_63e70e
mov al, byte ptr [esi + 044h]
test al, al
je short loc_63e70e
mov edx, dword ptr [esi + 0Ch]
push edx
push edi
lea ecx, [esp + 018h]
call near ptr _ZN23CEventCopCarBeingStolenC2EP4CPedP8CVehicle
lea eax, [esp + 010h]
push ebp
push eax
mov dword ptr [esp + 048h], 015h
call near ptr _Z19GetEventGlobalGroupv
mov ecx, eax
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 010h]
mov dword ptr [esp + 040h], 0FFFFFFFFh
call near ptr _ZN23CEventCopCarBeingStolenD2Ev
loc_63e70e:
mov eax, dword ptr [edi + 046Ch]
test ah, 1
jne near ptr loc_63e7a2
mov al, byte ptr [esi + 010h]
test al, 1
je short loc_63e7a2
test al, 6
jne short loc_63e7a2
push edi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov ebp, eax
add esp, 4
test ebp, ebp
je short loc_63e7a2
push edi
lea ecx, [ebp + 8]
call near ptr _ZNK19CPedGroupMembership8IsLeaderEPK4CPed
test al, al
je short loc_63e7a2
push 0Ch
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
test eax, eax
mov dword ptr [esp + 040h], 016h
je short loc_63e767
mov ecx, eax
call near ptr _CEvent_86E6B0__constructor
jmp short loc_63e769
loc_63e767:
xor eax, eax
loc_63e769:
push eax
push edi
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 048h], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
lea ecx, [esp + 024h]
push ecx
lea ecx, [ebp + 030h]
mov dword ptr [esp + 044h], 017h
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 024h]
mov dword ptr [esp + 040h], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventD2Ev
loc_63e7a2:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_63e7f6
mov eax, dword ptr [edi + 046Ch]
test ah, 1
jne short loc_63e7f6
mov ebp, dword ptr [esi + 0Ch]
test ebp, ebp
je short loc_63e7f6
mov eax, dword ptr [ebp + 0460h]
test eax, eax
je short loc_63e7f6
test byte ptr [esi + 010h], 2
jne short loc_63e7f6
fld dword ptr [esi + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne near ptr def_63E32C
fld dword ptr [esi + 048h]
call near ptr __ftol2
mov byte ptr [ebp + 03D0h], al
jmp near ptr def_63E32C
loc_63e7f6:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr def_63E32C
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je near ptr def_63E32C
mov edi, dword ptr [esi + 0Ch]
test edi, edi
je near ptr def_63E32C
fld dword ptr [esi + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne near ptr def_63E32C
fld dword ptr [esi + 048h]
call near ptr __ftol2
mov byte ptr [edi + 03D0h], al
jmp near ptr def_63E32C
loc_63e846:
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + 014h]
mov ecx, dword ptr [eax]
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esi + 014h]
cmp eax, 0Ah
jl short loc_63e897
cmp eax, 0Bh
jg short loc_63e897
fld dword ptr [esp + 010h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 018h]
loc_63e897:
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 013h
je near ptr loc_63e941
mov edx, dword ptr [esi + 040h]
lea ecx, [esp + 010h]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleWaitUntilPedIsOutCar__ctor
jmp short loc_63e943
loc_63e8c7:
mov ecx, dword ptr [esp + 04Ch]
cmp ecx, ebp
je short loc_63e903
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_63e903
mov al, byte ptr ds:[_ZN10CPlayerPed39bHasDisplayedPlayerQuitEnterCarHelpTextE]
test al, al
jne short loc_63e903
push ebp
push ebp
push ebp
push offset aJck_hlp
mov ecx, offset TheText
mov byte ptr ds:[_ZN10CPlayerPed39bHasDisplayedPlayerQuitEnterCarHelpTextE], 1
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN4CHud14SetHelpMessageEPcbbb
add esp, 010h
loc_63e903:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
cmp eax, ebp
mov dword ptr [esp + 040h], 9
je short loc_63e941
mov edx, dword ptr [esi + 038h]
xor ecx, ecx
mov cl, byte ptr [esi + 010h]
shr cl, 2
and ecx, 0FFFFFF01h
push ecx
mov ecx, dword ptr [esi + 014h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleCarSlowDragPedOut__ctor
jmp short loc_63e943
loc_63e941:
xor eax, eax
loc_63e943:
mov dword ptr [esp + 0Ch], eax
def_63E32C:
mov ecx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 0Ch]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 038h
ret 8
nop
jpt_63E32C:
dd offset loc_63e333
dd offset loc_63e391
dd offset loc_63e3cb
dd offset loc_63e40f
dd offset loc_63e445
jpt_63E4D0:
dd offset loc_63e5e1
dd offset loc_63e50d
dd offset loc_63e543
dd offset def_63E32C
dd offset loc_63e4d7
dd offset loc_63e5ab
dd offset loc_63e579
.text ends
end
