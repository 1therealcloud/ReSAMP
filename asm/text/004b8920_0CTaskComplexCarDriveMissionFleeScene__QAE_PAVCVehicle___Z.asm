.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z:near
extern ??_7CTaskComplexCarDriveMissionFleeScene@@6B@:byte
public ??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z
.text segment byte public use32 'CODE'
??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z:
mov eax, dword ptr [esp + 4]
push esi
push 042200000h
push 2
push 1
push 0
push eax
mov esi, ecx
call near ptr ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z
mov dword ptr [esi], offset ??_7CTaskComplexCarDriveMissionFleeScene@@6B@
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
