.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CTaskSimpleGetUp17FinishAnimGetUpCBEP21CAnimBlendAssociationPv
.text segment byte public use32 'CODE'
_ZN16CTaskSimpleGetUp17FinishAnimGetUpCBEP21CAnimBlendAssociationPv:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [eax + 0Ch]
mov cl, 1
mov byte ptr [eax + 9], cl
mov dword ptr [edx + 01Ch], 0C47A0000h
mov dword ptr [eax + 0Ch], 0
mov byte ptr [eax + 8], cl
ret
db 090h,090h
.text ends
end
