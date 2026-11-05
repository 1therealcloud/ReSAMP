.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN30CTaskSimpleCarSlowBeDraggedOut31FinishAnimCarSlowBeDraggedOutCBEP21CAnimBlendAssociationPv
.text segment byte public use32 'CODE'
_ZN30CTaskSimpleCarSlowBeDraggedOut31FinishAnimCarSlowBeDraggedOutCBEP21CAnimBlendAssociationPv:
mov eax, dword ptr [esp + 8]
mov byte ptr [eax + 8], 1
mov dword ptr [eax + 0Ch], 0
ret
.text ends
end
