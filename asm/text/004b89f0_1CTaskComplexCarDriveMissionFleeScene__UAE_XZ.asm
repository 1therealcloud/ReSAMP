.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexCarDriveMissionFleeScene@@6B@:byte
extern CTaskComplexCarDriveMission__dtor:near
public ??1CTaskComplexCarDriveMissionFleeScene@@UAE@XZ
.text segment byte public use32 'CODE'
??1CTaskComplexCarDriveMissionFleeScene@@UAE@XZ:
mov dword ptr [ecx], offset ??_7CTaskComplexCarDriveMissionFleeScene@@6B@
jmp near ptr CTaskComplexCarDriveMission__dtor
db 090h,090h,090h,090h,090h
.text ends
end
