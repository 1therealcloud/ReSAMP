.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimplePause@@QAE@H@Z:near
extern CEventLeaderExitedCarAsDriver__ctor:near
extern CTaskComplexGetOffBoat__ctor:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN16CEventGroupEventC2EP4CPedP6CEvent:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei:near
extern _ZN5CTasknwEj:near
extern _ZN6CEventnwEj:near
extern _ZNK19CPedGroupMembership8IsLeaderEPK4CPed:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_641fc0:near
extern _printf:near
extern aCtaskcomplexleavecar:byte
extern sub_4f5ba0:near
extern sub_5dfd90:near
public _ZN20CTaskComplexLeaveCar18CreateFirstSubTaskEP4CPed
public loc_641ff2
public loc_642015
public loc_642040
public loc_642064
public loc_6420b3
public loc_6420b5
public loc_6420ee
public loc_642103
public loc_642118
public loc_64215e
public loc_64219a
.text segment byte public use32 'CODE'
_ZN20CTaskComplexLeaveCar18CreateFirstSubTaskEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_641fc0
push eax
mov dword ptr fs:[0], esp
sub esp, 014h
push ebx
push esi
mov esi, dword ptr [esp + 02Ch]
cmp dword ptr [esi + 0530h], 03Fh
mov ebx, ecx
je short loc_641ff2
test byte ptr [esi + 0474h], 040h
je short loc_642015
loc_641ff2:
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_642015
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
mov dword ptr [esp + 024h], 0Fh
jmp short loc_642040
loc_642015:
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne short loc_642064
push offset aCtaskcomplexleavecar
call near ptr _printf
push 018h
call near ptr _ZN5CTasknwEj
add esp, 8
mov dword ptr [esp + 02Ch], eax
mov dword ptr [esp + 024h], 01Fh
loc_642040:
test eax, eax
je near ptr loc_64219a
push -1
mov ecx, eax
call near ptr ??0CTaskSimplePause@@QAE@H@Z
pop esi
pop ebx
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
loc_642064:
mov eax, dword ptr [ebx + 0Ch]
cmp dword ptr [eax + 0460h], esi
jne near ptr loc_642118
push edi
push esi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov edi, eax
add esp, 4
test edi, edi
je short loc_6420ee
push esi
lea ecx, [edi + 8]
call near ptr _ZNK19CPedGroupMembership8IsLeaderEPK4CPed
test al, al
je short loc_6420ee
push 014h
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 020h
je short loc_6420b3
mov ecx, eax
call near ptr CEventLeaderExitedCarAsDriver__ctor
jmp short loc_6420b5
loc_6420b3:
xor eax, eax
loc_6420b5:
push eax
push esi
lea ecx, [esp + 014h]
mov dword ptr [esp + 030h], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
lea ecx, [esp + 0Ch]
push ecx
lea ecx, [edi + 030h]
mov dword ptr [esp + 02Ch], 021h
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 028h], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventD2Ev
loc_6420ee:
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
pop edi
jne short loc_642103
mov ecx, esi
call near ptr sub_5dfd90
jmp short loc_642118
loc_642103:
mov esi, dword ptr [esi + 058Ch]
test esi, esi
je short loc_642118
lea ecx, [esi + 0138h]
call near ptr sub_4f5ba0
loc_642118:
mov edx, dword ptr [ebx + 0Ch]
cmp dword ptr [edx + 0590h], 5
jne short loc_64215e
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 030h
je short loc_64219a
mov ecx, dword ptr [ebx + 0Ch]
push 0
push ecx
mov ecx, eax
call near ptr CTaskComplexGetOffBoat__ctor
pop esi
pop ebx
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
loc_64215e:
push 070h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 032h
je short loc_64219a
mov edx, dword ptr [ebx + 014h]
mov ecx, dword ptr [ebx + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei
pop esi
pop ebx
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
loc_64219a:
mov ecx, dword ptr [esp + 01Ch]
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
db 090h
.text ends
end
