.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexDestroyCar__ctor:near
extern CTaskComplexLeaveCarAndFlee__ctor:near
extern CTaskComplexLeaveCarAndWander__ctor:near
extern CTaskComplexScreamInCarThenLeave__ctor:near
extern CTaskComplexSmartFleeEntity__ctor:near
extern _ZN11CTheScripts18IsPlayerOnAMissionEv:near
extern _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN24CTaskComplexKillCriminalC2EP4CPedb:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN5CTasknwEj:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern _eh_handler_4c1590:near
extern g_InterestingEvents:byte
extern random:near
extern sub_4bc3e0:near
extern unk_86f674:byte
extern unk_86f678:byte
extern unk_c18cec:byte
extern unk_c18cf0:byte
public sub_4c1590
public loc_4c1649
public loc_4c1653
public loc_4c16df
public loc_4c16ed
public loc_4c16fd
public loc_4c1718
public loc_4c1755
public loc_4c1786
public loc_4c179b
public loc_4c17ce
public loc_4c1827
public loc_4c185f
public loc_4c18b1
public loc_4c18c7
public loc_4c18e8
public loc_4c18ea
public loc_4c18f1
public loc_4c18f2
.text segment byte public use32 'CODE'
sub_4c1590:
push -1
push offset _eh_handler_4c1590
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
mov ebx, dword ptr [esp + 018h]
push ebp
push esi
mov esi, dword ptr [ebx + 018h]
test esi, esi
mov ebp, ecx
mov dword ptr [esp + 0Ch], ebp
je near ptr loc_4c18f2
push edi
mov edi, dword ptr [ebx + 014h]
test edi, edi
mov dword ptr [esp + 024h], edi
je near ptr loc_4c18f1
mov eax, dword ptr [ebp]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je near ptr loc_4c18f1
mov ecx, dword ptr [eax + 058Ch]
push eax
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
mov eax, dword ptr [esi + 0384h]
movzx ecx, byte ptr [eax + 0DEh]
add ecx, 058h
cmp ecx, 067h
jne short loc_4c1653
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je short loc_4c1649
mov edx, dword ptr ds:[unk_c18cf0]
mov ecx, dword ptr ds:[unk_86f678]
push edx
mov edx, dword ptr ds:[unk_86f674]
push ecx
mov ecx, dword ptr ds:[unk_c18cec]
push edx
push ecx
push 0
push edi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
mov dword ptr [ebp + 024h], eax
jmp near ptr loc_4c18f1
loc_4c1649:
xor eax, eax
mov dword ptr [ebp + 024h], eax
jmp near ptr loc_4c18f1
loc_4c1653:
push esi
push 014h
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
mov edi, dword ptr [ebx + 01Ch]
push 0258h
push 012Ch
call near ptr random
mov ebp, eax
movsx eax, word ptr [ebx + 0Eh]
add esp, 8
cmp eax, 02C4h
jg near ptr loc_4c17ce
je near ptr loc_4c1755
cmp eax, 02C2h
jg near ptr loc_4c1718
je short loc_4c16fd
cmp eax, 0C8h
je short loc_4c16ed
cmp eax, 02C0h
jne near ptr loc_4c18f1
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 1
je short loc_4c16df
push 1
push 0
push ebp
push edi
push esi
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
mov edx, dword ptr [esp + 010h]
mov dword ptr [edx + 024h], eax
jmp near ptr loc_4c18f1
loc_4c16df:
mov edx, dword ptr [esp + 010h]
xor eax, eax
mov dword ptr [edx + 024h], eax
jmp near ptr loc_4c18f1
loc_4c16ed:
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax + 024h], 0
jmp near ptr loc_4c18f1
loc_4c16fd:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 01Ch], 2
jmp near ptr loc_4c18c7
loc_4c1718:
cmp eax, 02C3h
jne near ptr loc_4c18f1
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 3
je short loc_4c16df
push 0
push ebp
push edi
push esi
mov ecx, eax
call near ptr CTaskComplexLeaveCarAndWander__ctor
mov edx, dword ptr [esp + 010h]
mov dword ptr [edx + 024h], eax
jmp near ptr loc_4c18f1
loc_4c1755:
mov ecx, dword ptr [esp + 024h]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4c179b
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
je short loc_4c179b
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 01Ch], 4
jmp near ptr loc_4c18c7
loc_4c1786:
push 0
push ebp
push edi
lea edx, [esi + 4]
push edx
push esi
mov ecx, eax
call near ptr CTaskComplexLeaveCarAndFlee__ctor
jmp near ptr loc_4c18ea
loc_4c179b:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 5
je near ptr loc_4c16df
push edi
push esi
mov ecx, eax
call near ptr CTaskComplexScreamInCarThenLeave__ctor
mov edx, dword ptr [esp + 010h]
mov dword ptr [edx + 024h], eax
jmp near ptr loc_4c18f1
loc_4c17ce:
sub eax, 03E8h
je near ptr loc_4c185f
sub eax, 3
je short loc_4c1827
sub eax, 066h
jne near ptr loc_4c18f1
mov esi, dword ptr [esp + 024h]
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_4c16ed
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 9
je near ptr loc_4c18e8
push 0
push esi
mov ecx, eax
call near ptr _ZN24CTaskComplexKillCriminalC2EP4CPedb
jmp near ptr loc_4c18ea
loc_4c1827:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 6
je near ptr loc_4c16df
push 0
push 0
push 0
push esi
mov ecx, eax
call near ptr CTaskComplexDestroyCar__ctor
mov edx, dword ptr [esp + 010h]
mov dword ptr [edx + 024h], eax
jmp near ptr loc_4c18f1
loc_4c185f:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax]
push ebx
mov ebx, dword ptr [esp + 028h]
push ebx
push ecx
call near ptr sub_4bc3e0
add esp, 0Ch
test al, al
je short loc_4c18b1
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 7
je near ptr loc_4c16df
push 1
push 0
push 0
push 0
push -1
push ebx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
mov edx, dword ptr [esp + 010h]
mov dword ptr [edx + 024h], eax
jmp short loc_4c18f1
loc_4c18b1:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 01Ch], 8
loc_4c18c7:
test eax, eax
je short loc_4c18e8
mov edx, dword ptr [esi + 014h]
test edx, edx
je near ptr loc_4c1786
push 0
push ebp
push edi
add edx, 030h
push edx
push esi
mov ecx, eax
call near ptr CTaskComplexLeaveCarAndFlee__ctor
jmp short loc_4c18ea
loc_4c18e8:
xor eax, eax
loc_4c18ea:
mov ecx, dword ptr [esp + 010h]
mov dword ptr [ecx + 024h], eax
loc_4c18f1:
pop edi
loc_4c18f2:
mov ecx, dword ptr [esp + 010h]
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
