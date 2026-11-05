.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern CTaskSimpleTired__ctor:near
extern CTask_8700A8__constructor:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei:near
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:near
extern _ZN5CTasknwEj:near
extern _eh_handler_673070:near
extern unk_86fc7c:byte
extern unk_86fc80:byte
public sub_673070
public loc_6730f1
public loc_67312b
public loc_673150
public loc_673152
public loc_673195
public loc_673197
public loc_6731a7
public loc_6731d5
public loc_6731d7
public loc_6731ec
public loc_673232
public loc_67326a
public loc_673273
public loc_673307
public loc_67336f
public loc_673371
public loc_673385
public loc_6733c0
public loc_6733c9
.text segment byte public use32 'CODE'
sub_673070:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_673070
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
sub esp, 018h
push esi
push edi
xor edi, edi
cmp eax, 02CFh
mov esi, ecx
jg near ptr loc_673273
je near ptr loc_673232
cmp eax, 0F4h
jg near ptr loc_6731ec
je short loc_67312b
sub eax, 0CBh
je short loc_6730f1
sub eax, 010h
jne near ptr loc_6733c9
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
test eax, eax
mov dword ptr [esp + 028h], 8
je near ptr loc_67326a
push 03E8h
mov ecx, eax
call near ptr CTaskSimpleTired__ctor
mov edi, eax
jmp near ptr loc_6733c9
loc_6730f1:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
test eax, eax
mov dword ptr [esp + 028h], 4
je near ptr loc_67326a
push 041000000h
push 0
push 0
push 07D0h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov edi, eax
jmp near ptr loc_6733c9
loc_67312b:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
test eax, eax
mov dword ptr [esp + 028h], 5
je short loc_673150
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov edi, eax
jmp short loc_673152
loc_673150:
xor edi, edi
loc_673152:
test byte ptr [esi + 054h], 2
mov dword ptr [esp + 028h], 0FFFFFFFFh
je short loc_6731a7
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
test eax, eax
mov dword ptr [esp + 028h], 6
je short loc_673195
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
jmp short loc_673197
loc_673195:
xor eax, eax
loc_673197:
push eax
mov ecx, edi
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
loc_6731a7:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
test eax, eax
mov dword ptr [esp + 028h], 7
je short loc_6731d5
push 041000000h
push 0
push 0
push 064h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_6731d7
loc_6731d5:
xor eax, eax
loc_6731d7:
push eax
mov ecx, edi
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
jmp near ptr loc_6733c9
loc_6731ec:
cmp eax, 02C0h
jne near ptr loc_6733c9
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 0
je short loc_67326a
mov edx, dword ptr [esp + 034h]
mov ecx, dword ptr [edx + 058Ch]
push 0
push 1
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
mov edi, eax
jmp near ptr loc_6733c9
loc_673232:
push 070h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 9
je short loc_67326a
mov edx, dword ptr [esp + 034h]
mov ecx, dword ptr [edx + 058Ch]
push 07D0h
push ecx
mov ecx, eax
call near ptr _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei
mov edi, eax
jmp near ptr loc_6733c9
loc_67326a:
xor eax, eax
mov edi, eax
jmp near ptr loc_6733c9
loc_673273:
cmp eax, 0398h
jg near ptr loc_6733c0
je near ptr loc_673385
sub eax, 0387h
je short loc_673307
sub eax, 3
jne near ptr loc_6733c9
push 060h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 030h], edi
test edi, edi
mov dword ptr [esp + 028h], 1
je short loc_67326a
mov edx, dword ptr [esi + 040h]
lea eax, [esp + 8]
push eax
mov eax, dword ptr [esi + 0Ch]
push eax
mov eax, dword ptr [esp + 03Ch]
lea ecx, [esi + 040h]
push eax
call dword ptr [edx]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 010h]
push 1
push -1
push 0
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr [esi + 024h]
push ecx
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [esi + 01Ch]
push edx
mov edx, dword ptr [esi + 050h]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esi + 018h]
push eax
lea ecx, [esp + 02Ch]
push ecx
push edx
mov ecx, edi
call near ptr CTask_8700A8__constructor
mov edi, eax
jmp near ptr loc_6733c9
loc_673307:
push 028h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 030h], edi
test edi, edi
mov dword ptr [esp + 028h], 2
je short loc_67336f
mov eax, dword ptr [esi + 040h]
lea edx, [esp + 014h]
push edx
mov edx, dword ptr [esi + 0Ch]
push edx
mov edx, dword ptr [esp + 03Ch]
lea ecx, [esi + 040h]
push edx
call dword ptr [eax]
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
push 0
push 0
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esi + 01Ch]
push eax
mov eax, dword ptr [esi + 050h]
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr [esi + 018h]
push ecx
mov dword ptr [esp + 020h], edx
lea edx, [esp + 018h]
push edx
push eax
mov ecx, edi
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
jmp short loc_673371
loc_67336f:
xor eax, eax
loc_673371:
mov dl, byte ptr [eax + 024h]
mov cl, byte ptr [esi + 054h]
xor cl, dl
and cl, 8
xor dl, cl
mov edi, eax
mov byte ptr [eax + 024h], dl
jmp short loc_6733c9
loc_673385:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
test eax, eax
mov dword ptr [esp + 028h], 3
je near ptr loc_67326a
mov edx, dword ptr ds:[unk_86fc80]
mov ecx, dword ptr ds:[unk_86fc7c]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
mov edi, eax
jmp short loc_6733c9
loc_6733c0:
cmp eax, 0516h
jne short loc_6733c9
xor edi, edi
loc_6733c9:
mov ecx, dword ptr [esp + 020h]
mov eax, edi
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 024h
ret 8
db 090h,090h
.text ends
end
