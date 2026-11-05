.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern CTaskSimpleTired__ctor:near
extern CTask_8700A8__constructor:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:near
extern _ZN5CTasknwEj:near
extern _ZTV24CTaskSimpleCarDriveTimed:byte
extern _eh_handler_46f1e0:near
extern unk_86fc7c:byte
extern unk_86fc80:byte
public sub_46f1e0
public loc_46f260
public loc_46f269
public loc_46f29d
public loc_46f2c2
public loc_46f2c4
public loc_46f307
public loc_46f309
public loc_46f319
public loc_46f345
public loc_46f347
public loc_46f35c
public loc_46f39f
public loc_46f3ef
public loc_46f3f8
public loc_46f48f
public loc_46f4f5
public loc_46f4f7
public loc_46f50d
public loc_46f548
public loc_46f551
.text segment byte public use32 'CODE'
sub_46f1e0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_46f1e0
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
sub esp, 024h
push ebx
push esi
push edi
xor ebx, ebx
xor edi, edi
cmp eax, 02CFh
mov esi, ecx
jg near ptr loc_46f3f8
je near ptr loc_46f39f
cmp eax, 0F4h
jg near ptr loc_46f35c
je short loc_46f29d
sub eax, 0CBh
je short loc_46f269
sub eax, 010h
jne near ptr loc_46f551
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 044h], eax
cmp eax, ebx
mov dword ptr [esp + 038h], 8
je short loc_46f260
push 03E8h
mov ecx, eax
call near ptr CTaskSimpleTired__ctor
mov edi, eax
jmp near ptr loc_46f551
loc_46f260:
xor eax, eax
mov edi, eax
jmp near ptr loc_46f551
loc_46f269:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 044h], eax
cmp eax, ebx
mov dword ptr [esp + 038h], 4
je short loc_46f260
push 041000000h
push ebx
push ebx
push 07D0h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov edi, eax
jmp near ptr loc_46f551
loc_46f29d:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 044h], eax
cmp eax, ebx
mov dword ptr [esp + 038h], 5
je short loc_46f2c2
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov edi, eax
jmp short loc_46f2c4
loc_46f2c2:
xor edi, edi
loc_46f2c4:
test byte ptr [esi + 048h], 2
mov dword ptr [esp + 038h], 0FFFFFFFFh
je short loc_46f319
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 044h], eax
cmp eax, ebx
mov dword ptr [esp + 038h], 6
je short loc_46f307
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
jmp short loc_46f309
loc_46f307:
xor eax, eax
loc_46f309:
push eax
mov ecx, edi
mov dword ptr [esp + 03Ch], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
loc_46f319:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 044h], eax
cmp eax, ebx
mov dword ptr [esp + 038h], 7
je short loc_46f345
push 041000000h
push ebx
push ebx
push 064h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_46f347
loc_46f345:
xor eax, eax
loc_46f347:
push eax
mov ecx, edi
mov dword ptr [esp + 03Ch], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
jmp near ptr loc_46f551
loc_46f35c:
cmp eax, 02C0h
jne near ptr loc_46f551
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
cmp eax, ebx
mov dword ptr [esp + 038h], ebx
je near ptr loc_46f260
mov edx, dword ptr [esp + 044h]
mov ecx, dword ptr [edx + 058Ch]
push ebx
push 1
push ebx
push ebx
push ecx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
mov edi, eax
jmp near ptr loc_46f551
loc_46f39f:
push 070h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 040h], esi
cmp esi, ebx
mov dword ptr [esp + 038h], 9
je short loc_46f3ef
mov edx, dword ptr [esp + 044h]
mov eax, dword ptr [edx + 058Ch]
push ebx
push ebx
push eax
mov ecx, esi
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
mov dword ptr [esi], offset _ZTV24CTaskSimpleCarDriveTimed
mov dword ptr [esi + 060h], 07D0h
mov dword ptr [esi + 064h], ebx
mov dword ptr [esi + 068h], ebx
mov byte ptr [esi + 06Ch], bl
mov byte ptr [esi + 06Dh], bl
mov edi, esi
jmp near ptr loc_46f551
loc_46f3ef:
xor esi, esi
mov edi, esi
jmp near ptr loc_46f551
loc_46f3f8:
cmp eax, 0398h
jg near ptr loc_46f548
je near ptr loc_46f50d
sub eax, 0387h
je short loc_46f48f
sub eax, 3
jne near ptr loc_46f551
push 060h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 040h], edi
cmp edi, ebx
mov dword ptr [esp + 038h], 1
je near ptr loc_46f260
mov edx, dword ptr [esi + 040h]
lea eax, [esp + 0Ch]
push eax
mov eax, dword ptr [esi + 0Ch]
push eax
mov eax, dword ptr [esp + 04Ch]
lea ecx, [esi + 040h]
push eax
call dword ptr [edx]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
push 1
push -1
push ebx
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [esi + 024h]
push ecx
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [esi + 01Ch]
push edx
mov edx, dword ptr [esi + 044h]
mov dword ptr [esp + 034h], eax
mov eax, dword ptr [esi + 018h]
push eax
lea ecx, [esp + 030h]
push ecx
push edx
mov ecx, edi
call near ptr CTask_8700A8__constructor
mov edi, eax
jmp near ptr loc_46f551
loc_46f48f:
push 028h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 040h], edi
cmp edi, ebx
mov dword ptr [esp + 038h], 2
je short loc_46f4f5
mov eax, dword ptr [esi + 040h]
lea edx, [esp + 0Ch]
push edx
mov edx, dword ptr [esi + 0Ch]
push edx
mov edx, dword ptr [esp + 04Ch]
lea ecx, [esi + 040h]
push edx
call dword ptr [eax]
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
push ebx
push ebx
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esi + 01Ch]
push eax
mov eax, dword ptr [esi + 044h]
mov dword ptr [esp + 034h], ecx
mov ecx, dword ptr [esi + 018h]
push ecx
mov dword ptr [esp + 03Ch], edx
lea edx, [esp + 034h]
push edx
push eax
mov ecx, edi
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
jmp short loc_46f4f7
loc_46f4f5:
xor eax, eax
loc_46f4f7:
mov bl, byte ptr [eax + 024h]
mov cl, byte ptr [esi + 048h]
xor cl, bl
and cl, 8
mov dl, bl
xor dl, cl
mov edi, eax
mov byte ptr [eax + 024h], dl
jmp short loc_46f551
loc_46f50d:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 044h], eax
cmp eax, ebx
mov dword ptr [esp + 038h], 3
je near ptr loc_46f260
mov edx, dword ptr ds:[unk_86fc80]
mov ecx, dword ptr ds:[unk_86fc7c]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
mov edi, eax
jmp short loc_46f551
loc_46f548:
cmp eax, 0516h
jne short loc_46f551
xor edi, edi
loc_46f551:
mov ecx, dword ptr [esp + 030h]
mov eax, edi
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 030h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
