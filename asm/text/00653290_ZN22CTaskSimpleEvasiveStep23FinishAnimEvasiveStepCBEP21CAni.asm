.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _ZN22CTaskSimpleEvasiveStep23FinishAnimEvasiveStepCBEP21CAnimBlendAssociationPv
public loc_6532b5
.text segment byte public use32 'CODE'
_ZN22CTaskSimpleEvasiveStep23FinishAnimEvasiveStepCBEP21CAnimBlendAssociationPv:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [ecx + 010h]
or byte ptr [eax + 02Eh], 4
mov edx, dword ptr [ecx + 010h]
fld dword ptr [edx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_6532b5
mov dword ptr [edx + 01Ch], 0C0800000h
loc_6532b5:
mov byte ptr [ecx + 0Ch], 1
mov dword ptr [ecx + 010h], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
