.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z:near
extern _ZN5CTasknwEj:near
extern _eh_handler_63dd70:near
public ?clone@CTaskComplexCarDriveMission@@UAEPAVCTask@@@Z
public loc_63ddce
.text segment byte public use32 'CODE'
?clone@CTaskComplexCarDriveMission@@UAEPAVCTask@@@Z:
push -1
push offset _eh_handler_63dd70
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 02Ch
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_63ddce
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [esi + 018h]
push ecx
mov ecx, dword ptr [esi + 028h]
push edx
mov edx, dword ptr [esi + 024h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_63ddce:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
