.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimplePause@@QAE@H@Z:near
extern CTaskComplexGetOffBoat__ctor:near
extern CTaskComplexGetUpAndStandStill__ctor:near
extern CTaskSimpleCarCloseDoorFromOutside__ctor:near
extern CTaskSimpleCarGetOut__ctor:near
extern CTaskSimpleCarJumpOut__ctor:near
extern CTaskSimpleDie__ctor:near
extern CTask_86ED98__constructor:near
extern CTask_86EDBC__constructor:near
extern CTask_86EE94__constructor:near
extern _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib:near
extern _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei:near
extern _ZN31CTaskComplexCarSlowBeDraggedOutC2EP8CVehicleib:near
extern _ZN5CTasknwEj:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_641530:near
public sub_641530
public loc_6415cc
public loc_641603
public loc_64163c
public loc_641679
public loc_6416da
public loc_64172f
public loc_64176a
public loc_6417a7
public loc_6417ea
public loc_641829
public loc_64186a
public loc_6418cf
public loc_641912
public loc_641955
public loc_641996
public loc_6419da
.text segment byte public use32 'CODE'
sub_641530:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_641530
push eax
mov eax, dword ptr [esp + 010h]
cmp eax, 032Ah
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
jg near ptr loc_64186a
je near ptr loc_641829
cmp eax, 02CCh
jg near ptr loc_641679
je near ptr loc_64163c
sub eax, 0CAh
je near ptr loc_641603
sub eax, 4
je short loc_6415cc
sub eax, 6
jne near ptr loc_6419da
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0Ch
je near ptr loc_6419da
mov ecx, dword ptr [esi + 02Ch]
mov edx, dword ptr [esi + 028h]
push ecx
mov ecx, dword ptr [esi + 024h]
push edx
push ecx
push 0
mov ecx, eax
call near ptr CTaskSimpleDie__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_6415cc:
push 0Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0Dh
je near ptr loc_6419da
mov ecx, eax
call near ptr CTaskComplexGetUpAndStandStill__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_641603:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0Fh
je near ptr loc_6419da
push -1
mov ecx, eax
call near ptr ??0CTaskSimplePause@@QAE@H@Z
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_64163c:
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0Eh
je near ptr loc_6419da
mov edx, dword ptr [esi + 0Ch]
push 0
push edx
mov ecx, eax
call near ptr CTaskComplexGetOffBoat__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_641679:
sub eax, 02CFh
je near ptr loc_6417ea
sub eax, 057h
je near ptr loc_6417a7
sub eax, 3
jne near ptr loc_6419da
mov al, byte ptr [esi + 01Ah]
test al, al
je short loc_6416da
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 2
je near ptr loc_6419da
mov ecx, dword ptr [esi + 0Ch]
push 2
push ecx
mov ecx, eax
call near ptr CTask_86ED98__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_6416da:
mov al, byte ptr [esi + 018h]
test al, al
je near ptr loc_64176a
mov ecx, dword ptr [esp + 018h]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
push 014h
je short loc_64172f
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 3
je near ptr loc_6419da
mov edx, dword ptr [esi + 0Ch]
push 0
push edx
mov ecx, eax
call near ptr CTask_86ED98__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_64172f:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 4
je near ptr loc_6419da
mov ecx, dword ptr [esi + 0Ch]
push 1
push ecx
mov ecx, eax
call near ptr CTask_86ED98__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_64176a:
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 5
je near ptr loc_6419da
mov edx, dword ptr [esi + 0Ch]
push 2
push edx
mov ecx, eax
call near ptr CTask_86ED98__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_6417a7:
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 9
je near ptr loc_6419da
mov ecx, dword ptr [esi + 01Ch]
mov edx, dword ptr [esi + 010h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleCarCloseDoorFromOutside__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_6417ea:
push 070h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je near ptr loc_6419da
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_641829:
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je near ptr loc_6419da
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 0Ch]
push 0
push edx
push ecx
mov ecx, eax
call near ptr CTask_86EDBC__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_64186a:
cmp eax, 0330h
jg near ptr loc_641996
je near ptr loc_641955
sub eax, 032Dh
je near ptr loc_641912
dec eax
je short loc_6418cf
dec eax
jne near ptr loc_6419da
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 6
je near ptr loc_6419da
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTask_86EE94__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_6418cf:
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 8
je near ptr loc_6419da
mov edx, dword ptr [esi + 01Ch]
mov ecx, dword ptr [esi + 010h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleCarJumpOut__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_641912:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 7
je near ptr loc_6419da
mov ecx, dword ptr [esi + 01Ch]
mov edx, dword ptr [esi + 010h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleCarGetOut__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_641955:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0Ah
je short loc_6419da
mov ecx, dword ptr [esi + 010h]
xor edx, edx
mov dl, byte ptr [esi + 018h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_641996:
cmp eax, 0337h
jne short loc_6419da
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0Bh
je short loc_6419da
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [esi + 0Ch]
push 1
push ecx
push edx
mov ecx, eax
call near ptr _ZN31CTaskComplexCarSlowBeDraggedOutC2EP8CVehicleib
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_6419da:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
db 090h,090h
.text ends
end
