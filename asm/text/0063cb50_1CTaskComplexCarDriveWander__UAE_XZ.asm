.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexCarDriveD2Ev:near
extern _ZTV26CTaskComplexCarDriveWander:byte
public ??1CTaskComplexCarDriveWander@@UAE@XZ
.text segment byte public use32 'CODE'
??1CTaskComplexCarDriveWander@@UAE@XZ:
mov dword ptr [ecx], offset _ZTV26CTaskComplexCarDriveWander
jmp near ptr _ZN20CTaskComplexCarDriveD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
