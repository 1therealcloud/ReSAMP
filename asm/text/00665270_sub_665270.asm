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
extern _eh_handler_665270:near
extern unk_86fc7c:byte
extern unk_86fc80:byte
public sub_665270
public loc_6652f0
public loc_6652f9
public loc_66532d
public loc_665352
public loc_665354
public loc_665397
public loc_665399
public loc_6653a9
public loc_6653d5
public loc_6653d7
public loc_6653ec
public loc_66542f
public loc_66547f
public loc_665488
public loc_66551f
public loc_665585
public loc_665587
public loc_66559d
public loc_6655d8
public loc_6655e1
.text segment byte public use32 'CODE'
sub_665270:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_665270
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
jg near ptr loc_665488
je near ptr loc_66542f
cmp eax, 0F4h
jg near ptr loc_6653ec
je short loc_66532d
sub eax, 0CBh
je short loc_6652f9
sub eax, 010h
jne near ptr loc_6655e1
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 044h], eax
cmp eax, ebx
mov dword ptr [esp + 038h], 8
je short loc_6652f0
push 03E8h
mov ecx, eax
call near ptr CTaskSimpleTired__ctor
mov edi, eax
jmp near ptr loc_6655e1
loc_6652f0:
xor eax, eax
mov edi, eax
jmp near ptr loc_6655e1
loc_6652f9:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 044h], eax
cmp eax, ebx
mov dword ptr [esp + 038h], 4
je short loc_6652f0
push 041000000h
push ebx
push ebx
push 07D0h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov edi, eax
jmp near ptr loc_6655e1
loc_66532d:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 044h], eax
cmp eax, ebx
mov dword ptr [esp + 038h], 5
je short loc_665352
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov edi, eax
jmp short loc_665354
loc_665352:
xor edi, edi
loc_665354:
test byte ptr [esi + 054h], 2
mov dword ptr [esp + 038h], 0FFFFFFFFh
je short loc_6653a9
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 044h], eax
cmp eax, ebx
mov dword ptr [esp + 038h], 6
je short loc_665397
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
jmp short loc_665399
loc_665397:
xor eax, eax
loc_665399:
push eax
mov ecx, edi
mov dword ptr [esp + 03Ch], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
loc_6653a9:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 044h], eax
cmp eax, ebx
mov dword ptr [esp + 038h], 7
je short loc_6653d5
push 041000000h
push ebx
push ebx
push 064h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_6653d7
loc_6653d5:
xor eax, eax
loc_6653d7:
push eax
mov ecx, edi
mov dword ptr [esp + 03Ch], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
jmp near ptr loc_6655e1
loc_6653ec:
cmp eax, 02C0h
jne near ptr loc_6655e1
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
cmp eax, ebx
mov dword ptr [esp + 038h], ebx
je near ptr loc_6652f0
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
jmp near ptr loc_6655e1
loc_66542f:
push 070h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 040h], esi
cmp esi, ebx
mov dword ptr [esp + 038h], 9
je short loc_66547f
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
jmp near ptr loc_6655e1
loc_66547f:
xor esi, esi
mov edi, esi
jmp near ptr loc_6655e1
loc_665488:
cmp eax, 0398h
jg near ptr loc_6655d8
je near ptr loc_66559d
sub eax, 0387h
je short loc_66551f
sub eax, 3
jne near ptr loc_6655e1
push 060h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 040h], edi
cmp edi, ebx
mov dword ptr [esp + 038h], 1
je near ptr loc_6652f0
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
mov edx, dword ptr [esi + 050h]
mov dword ptr [esp + 034h], eax
mov eax, dword ptr [esi + 018h]
push eax
lea ecx, [esp + 030h]
push ecx
push edx
mov ecx, edi
call near ptr CTask_8700A8__constructor
mov edi, eax
jmp near ptr loc_6655e1
loc_66551f:
push 028h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 040h], edi
cmp edi, ebx
mov dword ptr [esp + 038h], 2
je short loc_665585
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
mov eax, dword ptr [esi + 050h]
mov dword ptr [esp + 034h], ecx
mov ecx, dword ptr [esi + 018h]
push ecx
mov dword ptr [esp + 03Ch], edx
lea edx, [esp + 034h]
push edx
push eax
mov ecx, edi
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
jmp short loc_665587
loc_665585:
xor eax, eax
loc_665587:
mov bl, byte ptr [eax + 024h]
mov cl, byte ptr [esi + 054h]
xor cl, bl
and cl, 8
mov dl, bl
xor dl, cl
mov edi, eax
mov byte ptr [eax + 024h], dl
jmp short loc_6655e1
loc_66559d:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 044h], eax
cmp eax, ebx
mov dword ptr [esp + 038h], 3
je near ptr loc_6652f0
mov edx, dword ptr ds:[unk_86fc80]
mov ecx, dword ptr ds:[unk_86fc7c]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
mov edi, eax
jmp short loc_6655e1
loc_6655d8:
cmp eax, 0516h
jne short loc_6655e1
xor edi, edi
loc_6655e1:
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
