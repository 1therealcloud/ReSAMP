.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern CTask_86E74C__constructor:near
extern CTask_86F0B8__constructor:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN13CCarEnterExit35ComputeTargetDoorToEnterAsPassengerERK8CVehiclei:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei:near
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6408d0:near
extern sub_5f3b70:near
extern unk_858ce8:byte
extern unk_86fc7c:byte
extern unk_86fc80:byte
extern unk_86fc88:byte
public sub_6408d0
public loc_640949
public loc_640992
public loc_6409c8
public loc_6409d5
public loc_6409fa
public loc_6409fc
public loc_640a39
public loc_640a3b
public loc_640a7c
public loc_640a7e
public loc_640a93
public loc_640ac1
public loc_640ada
public loc_640b34
public loc_640b79
public loc_640b7c
public loc_640b9a
public loc_640b9c
public loc_640b9e
.text segment byte public use32 'CODE'
sub_6408d0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6408d0
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
sub esp, 0Ch
push esi
push edi
xor edi, edi
cmp eax, 0341h
mov esi, ecx
jg near ptr loc_640ac1
je near ptr loc_640a93
sub eax, 0F4h
je near ptr loc_6409d5
sub eax, 01D4h
je short loc_640949
sub eax, 7
jne near ptr loc_640b9e
push 070h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], edi
je near ptr loc_640b9a
mov ecx, dword ptr [esi + 0Ch]
push edi
push ecx
mov ecx, eax
call near ptr _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei
jmp near ptr loc_640b9c
loc_640949:
mov al, byte ptr [esi + 018h]
test al, al
je short loc_640992
mov edx, dword ptr [esi + 0Ch]
push 0
push edx
call near ptr _ZN13CCarEnterExit35ComputeTargetDoorToEnterAsPassengerERK8CVehiclei
push 02Ch
mov edi, eax
call near ptr _ZN5CTasknwEj
add esp, 0Ch
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 3
je short loc_6409c8
mov ecx, dword ptr [esi + 0Ch]
push 1
push -1
push edi
push ecx
mov ecx, eax
call near ptr CTask_86E74C__constructor
mov edx, dword ptr [esi + 01Ch]
mov dword ptr [eax + 01Ch], edx
jmp near ptr loc_640b9c
loc_640992:
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 4
je short loc_6409c8
mov ecx, dword ptr [esi + 0Ch]
push 1
push -1
push 0
push ecx
mov ecx, eax
call near ptr CTask_86E74C__constructor
mov edx, dword ptr [esi + 01Ch]
mov dword ptr [eax + 01Ch], edx
jmp near ptr loc_640b9c
loc_6409c8:
mov edx, dword ptr [esi + 01Ch]
xor eax, eax
mov dword ptr [eax + 01Ch], edx
jmp near ptr loc_640b9c
loc_6409d5:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 6
je short loc_6409fa
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov edi, eax
jmp short loc_6409fc
loc_6409fa:
xor edi, edi
loc_6409fc:
push 028h
mov dword ptr [esp + 020h], 0FFFFFFFFh
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 7
je short loc_640a39
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
jmp short loc_640a3b
loc_640a39:
xor eax, eax
loc_640a3b:
push eax
mov ecx, edi
mov dword ptr [esp + 020h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 8
je short loc_640a7c
push 041000000h
push 0
push 0
push 03E8h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_640a7e
loc_640a7c:
xor eax, eax
loc_640a7e:
push eax
mov ecx, edi
mov dword ptr [esp + 020h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
jmp near ptr loc_640b9e
loc_640a93:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 5
je near ptr loc_640b9a
mov edx, dword ptr [esi + 010h]
push edx
mov ecx, eax
call near ptr CTask_86F0B8__constructor
jmp near ptr loc_640b9c
loc_640ac1:
cmp eax, 0387h
je short loc_640ada
cmp eax, 0516h
jne near ptr loc_640b9e
xor edi, edi
jmp near ptr loc_640b9e
loc_640ada:
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [esp + 028h]
lea eax, [esp + 8]
push eax
push ecx
push edx
call near ptr sub_5f3b70
add esp, 0Ch
test al, al
push 028h
je short loc_640b34
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 1
je near ptr loc_640b9a
mov ecx, dword ptr ds:[unk_86fc88]
push 0
push 0
push ecx
mov ecx, dword ptr [esi + 01Ch]
push 03FC00000h
lea edx, [esp + 018h]
push edx
push ecx
mov ecx, eax
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
jmp short loc_640b9c
loc_640b34:
mov edx, dword ptr [esi + 0Ch]
movsx eax, word ptr [edx + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
fld dword ptr [eax + 024h]
fadd dword ptr ds:[unk_858ce8]
fstp dword ptr [esp + 028h]
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 2
je short loc_640b9a
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 014h]
test edx, edx
je short loc_640b79
lea ecx, [edx + 030h]
jmp short loc_640b7c
loc_640b79:
add ecx, 4
loc_640b7c:
mov edx, dword ptr ds:[unk_86fc88]
push 0
push 0
push edx
mov edx, dword ptr [esp + 030h]
push edx
push ecx
mov ecx, dword ptr [esi + 01Ch]
push ecx
mov ecx, eax
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
jmp short loc_640b9c
loc_640b9a:
xor eax, eax
loc_640b9c:
mov edi, eax
loc_640b9e:
mov ecx, dword ptr [esp + 014h]
mov eax, edi
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
