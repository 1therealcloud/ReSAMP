.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_86E6B0__constructor:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN13CCarEnterExit22IsPlayerToQuitCarEnterERK4CPedRK8CVehicleiP5CTask:near
extern _ZN16CEventGroupEventC2EP4CPedP6CEvent:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern _ZN6CEventnwEj:near
extern _ZNK19CPedGroupMembership8IsLeaderEPK4CPed:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_63a890:near
extern dummy_64EEC0:near
extern dummy_64EEE0:near
extern sub_5f7e40:near
extern sub_64f070:near
public _ZN20CTaskComplexEnterCar14ControlSubTaskEP4CPed
public loc_63a968
public loc_63a96a
public loc_63a9a3
public loc_63a9ce
public loc_63a9d3
public loc_63a9d6
public loc_63aa18
public loc_63aa3c
public loc_63aa47
public loc_63aad2
public loc_63aad4
public loc_63ab0d
public loc_63ab17
public loc_63ab28
public loc_63ab57
.text segment byte public use32 'CODE'
_ZN20CTaskComplexEnterCar14ControlSubTaskEP4CPed:
push -1
push offset _eh_handler_63a890
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 02Ch
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
push edi
mov edi, dword ptr [esp + 048h]
mov ecx, edi
mov dword ptr [esp + 0Ch], eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_63a9d6
test byte ptr [esi + 010h], 4
jne near ptr loc_63a9d6
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je near ptr loc_63a9d6
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esi + 04Ch]
push ecx
push edx
push eax
push edi
call near ptr _ZN13CCarEnterExit22IsPlayerToQuitCarEnterERK4CPedRK8CVehicleiP5CTask
add esp, 010h
test al, al
je near ptr loc_63a9d6
mov al, byte ptr [esi + 010h]
test al, 1
je near ptr loc_63a9a3
test al, 6
jne near ptr loc_63a9a3
push edi
call near ptr sub_5f7e40
add esp, 4
test al, al
je near ptr loc_63a9a3
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0327h
je short loc_63a9a3
push edi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov ebp, eax
add esp, 4
test ebp, ebp
je short loc_63a9a3
push edi
lea ecx, [ebp + 8]
call near ptr _ZNK19CPedGroupMembership8IsLeaderEPK4CPed
test al, al
je short loc_63a9a3
push 0Ch
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 048h], eax
test eax, eax
mov dword ptr [esp + 040h], 0
je short loc_63a968
mov ecx, eax
call near ptr _CEvent_86E6B0__constructor
jmp short loc_63a96a
loc_63a968:
xor eax, eax
loc_63a96a:
push eax
push edi
lea ecx, [esp + 018h]
mov dword ptr [esp + 048h], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
lea ecx, [esp + 010h]
push ecx
lea ecx, [ebp + 030h]
mov dword ptr [esp + 044h], 1
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 010h]
mov dword ptr [esp + 040h], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventD2Ev
loc_63a9a3:
mov eax, dword ptr [esi + 014h]
test eax, eax
jle short loc_63a9ce
mov edx, dword ptr [esi + 0Ch]
push eax
push edx
call near ptr sub_64f070
add esp, 8
test eax, eax
je short loc_63a9ce
test dword ptr [eax + 046Ch], 020000000h
je short loc_63a9ce
mov al, byte ptr [esi + 010h]
or al, 2
jmp short loc_63a9d3
loc_63a9ce:
mov al, byte ptr [esi + 010h]
or al, 4
loc_63a9d3:
mov byte ptr [esi + 010h], al
loc_63a9d6:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je near ptr loc_63ab17
push eax
call near ptr dummy_64EEC0
add esp, 4
test al, al
je near ptr loc_63ab17
push edi
call near ptr dummy_64EEE0
add esp, 4
test al, al
je near ptr loc_63ab17
test byte ptr [esi + 010h], 1
jne short loc_63aa18
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_63ab28
loc_63aa18:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0320h
jg short loc_63aa3c
je short loc_63aa47
cmp eax, 0C8h
je short loc_63aa47
cmp eax, 02CBh
je short loc_63aa47
jmp near ptr loc_63ab28
loc_63aa3c:
cmp eax, 032Ah
jne near ptr loc_63ab28
loc_63aa47:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_63ab28
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esi + 04Ch]
mov eax, dword ptr [esi + 0Ch]
push ecx
push edx
push eax
push edi
call near ptr _ZN13CCarEnterExit22IsPlayerToQuitCarEnterERK4CPedRK8CVehicleiP5CTask
add esp, 010h
test al, al
je near ptr loc_63ab28
mov al, byte ptr [esi + 010h]
test al, 1
je near ptr loc_63ab0d
test al, 6
jne near ptr loc_63ab0d
push edi
call near ptr sub_5f7e40
add esp, 4
test al, al
je short loc_63ab0d
push edi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov ebp, eax
add esp, 4
test ebp, ebp
je short loc_63ab0d
push edi
lea ecx, [ebp + 8]
call near ptr _ZNK19CPedGroupMembership8IsLeaderEPK4CPed
test al, al
je short loc_63ab0d
push 0Ch
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 048h], eax
test eax, eax
mov dword ptr [esp + 040h], 2
je short loc_63aad2
mov ecx, eax
call near ptr _CEvent_86E6B0__constructor
jmp short loc_63aad4
loc_63aad2:
xor eax, eax
loc_63aad4:
push eax
push edi
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 048h], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
lea ecx, [esp + 024h]
push ecx
lea ecx, [ebp + 030h]
mov dword ptr [esp + 044h], 3
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 024h]
mov dword ptr [esp + 040h], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventD2Ev
loc_63ab0d:
mov dword ptr [esp + 0Ch], 0
jmp short loc_63ab28
loc_63ab17:
mov ecx, dword ptr [esi + 8]
push 0
push 0
mov byte ptr [esi + 03Ch], 1
mov edx, dword ptr [ecx]
push edi
call dword ptr [edx + 018h]
loc_63ab28:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0320h
jne short loc_63ab57
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax + 034h]
test ecx, ecx
je short loc_63ab57
add eax, 038h
mov ecx, dword ptr [eax]
add esi, 02Ch
mov dword ptr [esi], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esi + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esi + 8], eax
loc_63ab57:
mov ecx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 0Ch]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 038h
ret 4
db 090h
.text ends
end
