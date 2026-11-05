.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexSequence17CreateNextSubTaskEP4CPedRiS2_:near
public _ZN20CTaskComplexSequence17CreateNextSubTaskEP4CPed
.text segment byte public use32 'CODE'
_ZN20CTaskComplexSequence17CreateNextSubTaskEP4CPed:
lea eax, [ecx + 034h]
push eax
mov eax, dword ptr [esp + 8]
lea edx, [ecx + 0Ch]
push edx
push eax
call near ptr _ZN20CTaskComplexSequence17CreateNextSubTaskEP4CPedRiS2_
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
