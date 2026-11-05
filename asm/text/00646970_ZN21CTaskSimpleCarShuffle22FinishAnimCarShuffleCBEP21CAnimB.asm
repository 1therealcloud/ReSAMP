.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN21CTaskSimpleCarShuffle22FinishAnimCarShuffleCBEP21CAnimBlendAssociationPv
public loc_646984
.text segment byte public use32 'CODE'
_ZN21CTaskSimpleCarShuffle22FinishAnimCarShuffleCBEP21CAnimBlendAssociationPv:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 0Ch]
xor edx, edx
cmp ecx, edx
je short loc_646984
mov dword ptr [ecx + 01Ch], 0C47A0000h
loc_646984:
mov dword ptr [eax + 0Ch], edx
mov byte ptr [eax + 8], 1
ret
db 090h,090h,090h,090h
.text ends
end
