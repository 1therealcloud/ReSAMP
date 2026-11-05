.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexLeaveCarAndFlee__ctor:near
extern _ZN11CTheScripts18IsPlayerOnAMissionEv:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _eh_handler_642510:near
extern _rand:near
extern sub_673d00:near
public sub_642510
public loc_642567
public loc_642569
public loc_64257b
public loc_6425c9
public loc_6425e8
public loc_64261e
public loc_642647
public loc_64266b
public loc_6426b5
.text segment byte public use32 'CODE'
sub_642510:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_642510
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
sub ecx, 02C2h
je near ptr loc_6425c9
sub ecx, 3
je short loc_64257b
sub ecx, 0251h
jne short loc_642569
mov eax, dword ptr [esp + 018h]
mov esi, dword ptr [eax + 047Ch]
push eax
call near ptr sub_673d00
add esp, 4
push 0
push 4
push eax
lea ecx, [esi + 4]
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
loc_642567:
xor eax, eax
loc_642569:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_64257b:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push 060h
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], 01388h
mov byte ptr [esi + 01Ch], 1
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_642567
mov ecx, dword ptr [esi + 0Ch]
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_6425c9:
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
je short loc_64261e
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 0Ch], 1
loc_6425e8:
test eax, eax
je near ptr loc_642567
mov esi, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 014h]
test edx, edx
je short loc_642647
push 0
push 0
push 0
add edx, 030h
push edx
push esi
mov ecx, eax
call near ptr CTaskComplexLeaveCarAndFlee__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_64261e:
call near ptr _rand
and eax, 03FFh
cmp eax, 0200h
push 028h
jle short loc_64266b
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 0Ch], 2
jmp short loc_6425e8
loc_642647:
push 0
push 0
push 0
lea edx, [esi + 4]
push edx
push esi
mov ecx, eax
call near ptr CTaskComplexLeaveCarAndFlee__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_64266b:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 3
je near ptr loc_642567
mov esi, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 014h]
test edx, edx
je short loc_6426b5
push 1
push 0
push 0
add edx, 030h
push edx
push esi
mov ecx, eax
call near ptr CTaskComplexLeaveCarAndFlee__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_6426b5:
push 1
push 0
push 0
lea edx, [esi + 4]
push edx
push esi
mov ecx, eax
call near ptr CTaskComplexLeaveCarAndFlee__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
