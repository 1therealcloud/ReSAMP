.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexLeaveCar18CreateFirstSubTaskEP4CPed:near
public _ZN26CTaskComplexLeaveCarAndDie18CreateFirstSubTaskEP4CPed
.text segment byte public use32 'CODE'
_ZN26CTaskComplexLeaveCarAndDie18CreateFirstSubTaskEP4CPed:
mov eax, dword ptr [esp + 4]
mov dword ptr [eax + 0530h], 036h
mov dword ptr [esp + 4], eax
jmp near ptr _ZN20CTaskComplexLeaveCar18CreateFirstSubTaskEP4CPed
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
