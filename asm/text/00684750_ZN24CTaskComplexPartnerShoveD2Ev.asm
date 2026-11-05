.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskComplexPartnerD2Ev:near
extern _ZTV24CTaskComplexPartnerShove:byte
public _ZN24CTaskComplexPartnerShoveD2Ev
.text segment byte public use32 'CODE'
_ZN24CTaskComplexPartnerShoveD2Ev:
mov dword ptr [ecx], offset _ZTV24CTaskComplexPartnerShove
jmp near ptr _ZN19CTaskComplexPartnerD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
