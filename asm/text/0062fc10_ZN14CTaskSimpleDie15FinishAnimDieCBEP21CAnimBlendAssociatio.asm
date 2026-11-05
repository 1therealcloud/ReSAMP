.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CTaskSimpleDie15FinishAnimDieCBEP21CAnimBlendAssociationPv
.text segment byte public use32 'CODE'
_ZN14CTaskSimpleDie15FinishAnimDieCBEP21CAnimBlendAssociationPv:
mov eax, dword ptr [esp + 8]
or byte ptr [eax + 020h], 1
mov dword ptr [eax + 024h], 0
ret
.text ends
end
