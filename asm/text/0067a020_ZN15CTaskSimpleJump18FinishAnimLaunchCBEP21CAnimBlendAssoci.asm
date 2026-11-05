.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CTaskSimpleJump18FinishAnimLaunchCBEP21CAnimBlendAssociationPv
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleJump18FinishAnimLaunchCBEP21CAnimBlendAssociationPv:
mov eax, dword ptr [esp + 8]
mov dword ptr [eax + 028h], 0
mov byte ptr [eax + 020h], 1
ret
.text ends
end
