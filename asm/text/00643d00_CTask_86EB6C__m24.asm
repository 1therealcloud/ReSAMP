.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__ComputeTargetDoorToExit:near
extern _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed:near
extern _ZN20CTaskComplexEnterCar18CreateFirstSubTaskEP4CPed:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern sub_6d1bd0:near
public CTask_86EB6C__m24
public loc_643d4c
public loc_643d5d
public loc_643d85
public loc_643d88
public loc_643de3
public loc_643dea
public loc_643dfb
.text segment byte public use32 'CODE'
CTask_86EB6C__m24:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 050h]
test eax, eax
je near ptr loc_643dfb
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je near ptr loc_643dfb
mov edx, dword ptr [eax + 046Ch]
test dh, 1
je near ptr loc_643dfb
push eax
call near ptr sub_6d1bd0
test al, al
jne short loc_643d4c
mov eax, dword ptr [esi + 050h]
mov ecx, dword ptr [eax + 058Ch]
push eax
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je near ptr loc_643dfb
loc_643d4c:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
push edi
lea edi, [esi + 0Ch]
je short loc_643d5d
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_643d5d:
mov eax, dword ptr [esi + 050h]
mov ecx, dword ptr [eax + 058Ch]
push edi
mov dword ptr [edi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [edi]
mov edx, dword ptr [ecx + 0460h]
mov eax, dword ptr [esi + 050h]
cmp edx, eax
mov cl, byte ptr [esi + 010h]
jne short loc_643d85
or cl, 1
jmp short loc_643d88
loc_643d85:
and cl, 0FEh
loc_643d88:
mov edi, dword ptr [edi]
mov dl, cl
and dl, 0FDh
or dl, 4
test edi, edi
mov byte ptr [esi + 010h], cl
mov byte ptr [esi + 010h], dl
je short loc_643dea
mov ecx, dword ptr [edi + 0384h]
mov edx, dword ptr [ecx + 0CCh]
test dh, 2
jne short loc_643de3
mov ecx, dword ptr [eax + 058Ch]
cmp dword ptr [ecx + 0590h], 9
je short loc_643de3
cmp dword ptr [ecx + 0594h], 2
je short loc_643de3
push eax
push edi
call near ptr CCarEnterExit__ComputeTargetDoorToExit
mov edx, dword ptr [esp + 014h]
add esp, 8
push edx
mov ecx, esi
mov dword ptr [esi + 01Ch], eax
call near ptr _ZN20CTaskComplexEnterCar18CreateFirstSubTaskEP4CPed
pop edi
pop esi
ret 4
loc_643de3:
mov dword ptr [esi + 01Ch], 0
loc_643dea:
mov edx, dword ptr [esp + 0Ch]
push edx
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar18CreateFirstSubTaskEP4CPed
pop edi
pop esi
ret 4
loc_643dfb:
mov eax, dword ptr [esp + 8]
push eax
push 0C8h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop esi
ret 4
.text ends
end
