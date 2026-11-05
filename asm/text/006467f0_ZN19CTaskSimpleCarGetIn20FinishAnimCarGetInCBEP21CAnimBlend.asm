.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN19CTaskSimpleCarGetIn20FinishAnimCarGetInCBEP21CAnimBlendAssociationPv
public loc_646808
.text segment byte public use32 'CODE'
_ZN19CTaskSimpleCarGetIn20FinishAnimCarGetInCBEP21CAnimBlendAssociationPv:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 0Ch]
xor edx, edx
cmp ecx, edx
mov byte ptr [eax + 8], 1
je short loc_646808
mov dword ptr [ecx + 01Ch], 0C47A0000h
loc_646808:
mov dword ptr [eax + 0Ch], edx
ret
db 090h,090h,090h,090h
.text ends
end
