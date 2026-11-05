.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN18CTaskSimpleGiveCPR19FinishGiveCPRAnimCBEP21CAnimBlendAssociationPv
.text segment byte public use32 'CODE'
_ZN18CTaskSimpleGiveCPR19FinishGiveCPRAnimCBEP21CAnimBlendAssociationPv:
mov eax, dword ptr [esp + 8]
mov cl, byte ptr [eax + 8]
or cl, 2
mov dword ptr [eax + 010h], 0
mov byte ptr [eax + 8], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
