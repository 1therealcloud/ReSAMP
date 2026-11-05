.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CTaskSimpleInAir17DeleteInAirAnimCBEP21CAnimBlendAssociationPv
public loc_678e7c
.text segment byte public use32 'CODE'
_ZN16CTaskSimpleInAir17DeleteInAirAnimCBEP21CAnimBlendAssociationPv:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_678e7c
mov ecx, dword ptr [esp + 4]
test ecx, ecx
je short loc_678e7c
cmp dword ptr [eax + 01Ch], ecx
jne short loc_678e7c
mov dword ptr [eax + 01Ch], 0
loc_678e7c:
ret
db 090h,090h,090h
.text ends
end
