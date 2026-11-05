.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern CTaskSimpleCreateCarAndGetIn__ctor:near
extern CTask_86EAAC__constructor:near
extern CTask_8700A8__constructor:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN24CTaskComplexDriveToPointC2EP8CVehicleRK7CVectorfiifi:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6705d0:near
extern unk_86fc88:byte
extern unk_86fca4:byte
extern unk_86fca8:byte
public sub_6705d0
public loc_67066b
public loc_6706b6
public loc_6706f2
public loc_670739
public loc_67075b
public loc_670770
public loc_670772
public loc_670785
public loc_6707d9
.text segment byte public use32 'CODE'
sub_6705d0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6705d0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 0340h
push edi
jg near ptr loc_67075b
je near ptr loc_6706f2
sub ecx, 02BDh
je near ptr loc_6706b6
sub ecx, 3
je short loc_67066b
sub ecx, 6
jne near ptr loc_670772
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 010h], 2
je near ptr loc_670770
mov edx, dword ptr [esi + 020h]
push 0
push 0BF800000h
push -1
push 0
push 0BF800000h
lea ecx, [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr _ZN24CTaskComplexDriveToPointC2EP8CVehicleRK7CVectorfiifi
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_67066b:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 3
je near ptr loc_670770
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [ecx + 058Ch]
push 0
push 1
push 0
push 0
push edx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_6706b6:
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je near ptr loc_670770
mov ecx, dword ptr [esi + 020h]
push ecx
mov ecx, eax
call near ptr CTask_86EAAC__constructor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_6706f2:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 5
je short loc_670770
mov edi, dword ptr [esp + 01Ch]
mov edx, dword ptr [edi + 014h]
test edx, edx
je short loc_670739
mov ecx, dword ptr [esi + 024h]
push ecx
add edx, 030h
push edx
mov ecx, eax
call near ptr CTaskSimpleCreateCarAndGetIn__ctor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_670739:
mov ecx, dword ptr [esi + 024h]
push ecx
lea edx, [edi + 4]
push edx
mov ecx, eax
call near ptr CTaskSimpleCreateCarAndGetIn__ctor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_67075b:
sub ecx, 0387h
je short loc_6707d9
sub ecx, 3
je short loc_670785
sub ecx, 018Ch
jne short loc_670772
loc_670770:
xor eax, eax
loc_670772:
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_670785:
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_670770
mov edx, dword ptr ds:[unk_86fca8]
mov ecx, dword ptr ds:[unk_86fca4]
push 1
push -1
push 0
push edx
mov edx, dword ptr [esi + 01Ch]
push ecx
push edx
mov edx, dword ptr [esi + 018h]
lea ecx, [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTask_8700A8__constructor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_6707d9:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 010h], 4
je near ptr loc_670770
mov ecx, dword ptr ds:[unk_86fc88]
mov edx, dword ptr [esi + 01Ch]
push 0
push 0
push ecx
push edx
mov edx, dword ptr [esi + 018h]
lea ecx, [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
