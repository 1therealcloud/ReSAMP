.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__ComputeTargetDoorToExit:near
extern CTaskSimpleCarSetPedInVehicle__ctor:near
extern CTaskSimpleCarShuffle__ctor:near
extern _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib:near
extern _ZN30CTaskSimpleCarSetPedInAsDriverC2EP8CVehicleP28CTaskUtilityLineUpPedWithCar:near
extern _ZN5CTasknwEj:near
extern _ZN8CVehicle12RemoveDriverEb:near
extern _ZN8CVehicle15RemovePassengerEP4CPed:near
extern _eh_handler_63d240:near
public sub_63d240
public loc_63d29a
public loc_63d2a0
public loc_63d2e4
public loc_63d328
public loc_63d375
public loc_63d3b1
public loc_63d402
public loc_63d404
.text segment byte public use32 'CODE'
sub_63d240:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_63d240
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 032Ch
push edi
jg near ptr loc_63d375
je near ptr loc_63d328
sub ecx, 0328h
je short loc_63d2e4
sub ecx, 3
jne near ptr loc_63d404
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [esp + 01Ch]
cmp dword ptr [ecx + 0460h], eax
jne short loc_63d29a
push 1
call near ptr _ZN8CVehicle12RemoveDriverEb
jmp short loc_63d2a0
loc_63d29a:
push eax
call near ptr _ZN8CVehicle15RemovePassengerEP4CPed
loc_63d2a0:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 010h], 2
je near ptr loc_63d402
mov ecx, dword ptr [esi + 024h]
mov edx, dword ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleCarSetPedInVehicle__ctor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_63d2e4:
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je near ptr loc_63d402
mov edx, dword ptr [esi + 024h]
mov ecx, dword ptr [esi + 010h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleCarShuffle__ctor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_63d328:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esi + 0Ch]
push eax
call near ptr _ZN8CVehicle15RemovePassengerEP4CPed
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je near ptr loc_63d402
mov ecx, dword ptr [esi + 024h]
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr _ZN30CTaskSimpleCarSetPedInAsDriverC2EP8CVehicleP28CTaskUtilityLineUpPedWithCar
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_63d375:
cmp ecx, 0330h
je short loc_63d3b1
cmp ecx, 0516h
jne short loc_63d404
mov ecx, dword ptr [esp + 01Ch]
xor eax, eax
test ecx, ecx
je short loc_63d404
mov edx, dword ptr [ecx + 046Ch]
test dh, 1
jne short loc_63d404
or dword ptr [ecx + 01Ch], 1
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_63d3b1:
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi + 058Ch]
push esi
push eax
call near ptr CCarEnterExit__ComputeTargetDoorToExit
push 018h
mov edi, eax
call near ptr _ZN5CTasknwEj
add esp, 0Ch
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 010h], 3
je short loc_63d402
mov ecx, dword ptr [esi + 058Ch]
push 1
push edi
push ecx
mov ecx, eax
call near ptr _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_63d402:
xor eax, eax
loc_63d404:
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
