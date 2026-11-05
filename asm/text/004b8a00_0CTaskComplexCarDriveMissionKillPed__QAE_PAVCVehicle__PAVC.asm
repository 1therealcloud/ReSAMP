.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z:near
extern ??_7CTaskComplexCarDriveMissionKillPed@@6B@:byte
public ??0CTaskComplexCarDriveMissionKillPed@@QAE@PAVCVehicle@@PAVCEntity@@@Z
.text segment byte public use32 'CODE'
??0CTaskComplexCarDriveMissionKillPed@@QAE@PAVCVehicle@@PAVCEntity@@@Z:
mov eax, dword ptr [esp + 8]
push esi
push 042200000h
push 3
push 036h
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
push eax
push ecx
mov ecx, esi
call near ptr ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z
mov dword ptr [esi], offset ??_7CTaskComplexCarDriveMissionKillPed@@6B@
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
