.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile16FireTruckControlEP5CFire:near
extern _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei:near
extern _ZN5CTasknwEj:near
extern _eh_handler_65a640:near
public _ZN26CTaskComplexUseWaterCannon14ControlSubTaskEP4CPed
public loc_65a68e
public loc_65a6a4
public loc_65a6e2
.text segment byte public use32 'CODE'
_ZN26CTaskComplexUseWaterCannon14ControlSubTaskEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_65a640
push eax
mov dword ptr fs:[0], esp
push ebx
push esi
push edi
mov edi, ecx
mov esi, dword ptr [edi + 8]
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 02C5h
jne short loc_65a68e
mov ebx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [ebx + 058Ch]
mov dl, byte ptr [ecx + 036h]
and dl, 0F8h
cmp dl, 018h
jne short loc_65a6a4
mov eax, dword ptr [edi + 0Ch]
test byte ptr [eax], 1
je short loc_65a6a4
push eax
call near ptr _ZN11CAutomobile16FireTruckControlEP5CFire
loc_65a68e:
mov eax, esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_65a6a4:
push 070h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_65a6e2
mov ecx, dword ptr [ebx + 058Ch]
push 0
push ecx
mov ecx, eax
call near ptr _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_65a6e2:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
xor eax, eax
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
