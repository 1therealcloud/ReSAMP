.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CTaskSimpleAnim15FinishRunAnimCBEP21CAnimBlendAssociationPv
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleAnim15FinishRunAnimCBEP21CAnimBlendAssociationPv:
mov eax, dword ptr [esp + 8]
or byte ptr [eax + 0Ch], 1
mov dword ptr [eax + 8], 0
ret
.text ends
end
