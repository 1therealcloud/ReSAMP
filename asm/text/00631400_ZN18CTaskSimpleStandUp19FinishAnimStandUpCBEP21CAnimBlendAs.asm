.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN18CTaskSimpleStandUp19FinishAnimStandUpCBEP21CAnimBlendAssociationPv
.text segment byte public use32 'CODE'
_ZN18CTaskSimpleStandUp19FinishAnimStandUpCBEP21CAnimBlendAssociationPv:
mov eax, dword ptr [esp + 8]
mov dword ptr [eax + 0Ch], 0
mov byte ptr [eax + 9], 1
ret
.text ends
end
