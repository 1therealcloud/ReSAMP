.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed:near
public _ZNK26CTaskComplexCarDriveWander27CreateSubTaskCannotGetInCarEP4CPed
.text segment byte public use32 'CODE'
_ZNK26CTaskComplexCarDriveWander27CreateSubTaskCannotGetInCarEP4CPed:
mov eax, dword ptr [esp + 4]
push eax
push 0390h
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
