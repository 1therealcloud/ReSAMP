.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK18CTaskComplexOnFire13CreateSubTaskEi:near
public _ZN18CTaskComplexOnFire18CreateFirstSubTaskEP4CPed
.text segment byte public use32 'CODE'
_ZN18CTaskComplexOnFire18CreateFirstSubTaskEP4CPed:
mov dword ptr [esp + 4], 038Fh
jmp near ptr _ZNK18CTaskComplexOnFire13CreateSubTaskEi
db 090h,090h,090h
.text ends
end
