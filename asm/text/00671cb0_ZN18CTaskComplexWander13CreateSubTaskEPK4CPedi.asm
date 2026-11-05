.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleScratchHead@@QAE@XZ:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei:near
extern _ZN42CTaskComplexCrossRoadLookAndAchieveHeadingC2Eif:near
extern _ZN49CTaskComplexObserveTrafficLightsAndAchieveHeadingC2Eif:near
extern _ZN5CTasknwEj:near
extern _ZNK18CTaskComplexWander20ComputeTargetHeadingEPK4CPed:near
extern _eh_handler_671cb0:near
extern sub_669f60:near
public _ZN18CTaskComplexWander13CreateSubTaskEPK4CPedi
public loc_671d39
public loc_671d88
public loc_671dd7
public loc_671e1e
public loc_671e36
public loc_671e38
public loc_671e4b
public loc_671ea5
.text segment byte public use32 'CODE'
_ZN18CTaskComplexWander13CreateSubTaskEPK4CPedi:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_671cb0
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 024h]
xor eax, eax
cmp ecx, 02C0h
push edi
jg near ptr loc_671e1e
je near ptr loc_671dd7
sub ecx, 0E1h
je near ptr loc_671d88
sub ecx, 2
je short loc_671d39
sub ecx, 0C2h
jne near ptr loc_671e38
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 5
je near ptr loc_671e36
mov ecx, eax
call near ptr ??0CTaskSimpleScratchHead@@QAE@XZ
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_671d39:
push 014h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 028h], edi
test edi, edi
mov dword ptr [esp + 01Ch], 4
je near ptr loc_671e36
mov eax, dword ptr [esp + 024h]
push eax
mov ecx, esi
call near ptr _ZNK18CTaskComplexWander20ComputeTargetHeadingEPK4CPed
push ecx
fstp dword ptr [esp]
push 07D0h
mov ecx, edi
call near ptr _ZN42CTaskComplexCrossRoadLookAndAchieveHeadingC2Eif
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_671d88:
push 014h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 028h], edi
test edi, edi
mov dword ptr [esp + 01Ch], 3
je near ptr loc_671e36
mov ecx, dword ptr [esp + 024h]
push ecx
mov ecx, esi
call near ptr _ZNK18CTaskComplexWander20ComputeTargetHeadingEPK4CPed
push ecx
fstp dword ptr [esp]
push 07D0h
mov ecx, edi
call near ptr _ZN49CTaskComplexObserveTrafficLightsAndAchieveHeadingC2Eif
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_671dd7:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je short loc_671e36
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [edx + 058Ch]
push 0
push 1
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_671e1e:
cmp ecx, 02CFh
je short loc_671ea5
cmp ecx, 0384h
je short loc_671e4b
cmp ecx, 0516h
jne short loc_671e38
loc_671e36:
xor eax, eax
loc_671e38:
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_671e4b:
mov ecx, dword ptr [esp + 024h]
lea edx, [esi + 01Ch]
push edx
lea eax, [esp + 0Ch]
push eax
push ecx
mov ecx, esi
call near ptr sub_669f60
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 2
je short loc_671e36
mov edx, dword ptr [esi + 014h]
push 0
push 0
push edx
mov edx, dword ptr [esi + 0Ch]
lea ecx, [esp + 014h]
push ecx
push edx
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_671ea5:
push 070h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 1
je near ptr loc_671e36
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [ecx + 058Ch]
push 07D0h
push edx
mov ecx, eax
call near ptr _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei
mov ecx, dword ptr [esp + 014h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
db 090h,090h,090h
.text ends
end
