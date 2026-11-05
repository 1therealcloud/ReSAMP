.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexCarDriveC2EP8CVehiclefii:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexCarDriveMission:byte
extern _eh_handler_63cc30:near
public ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z
public loc_63cc8d
.text segment byte public use32 'CODE'
??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z:
push -1
push offset _eh_handler_63cc30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 014h]
push esi
push eax
mov esi, ecx
mov ecx, dword ptr [esp + 02Ch]
push -1
push ecx
push edx
mov ecx, esi
mov dword ptr [esp + 014h], esi
call near ptr _ZN20CTaskComplexCarDriveC2EP8CVehiclefii
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
mov edx, dword ptr [esp + 020h]
lea eax, [esi + 024h]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset __vt__CTaskComplexCarDriveMission
mov dword ptr [eax], ecx
mov dword ptr [esi + 028h], edx
je short loc_63cc8d
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_63cc8d:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
