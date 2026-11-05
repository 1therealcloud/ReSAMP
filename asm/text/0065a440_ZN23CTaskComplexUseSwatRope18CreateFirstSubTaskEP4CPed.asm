.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK23CTaskComplexUseSwatRope13CreateSubTaskEiP4CPed:near
public _ZN23CTaskComplexUseSwatRope18CreateFirstSubTaskEP4CPed
.text segment byte public use32 'CODE'
_ZN23CTaskComplexUseSwatRope18CreateFirstSubTaskEP4CPed:
mov eax, dword ptr [esp + 4]
push eax
push 01A7h
call near ptr _ZNK23CTaskComplexUseSwatRope13CreateSubTaskEiP4CPed
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
