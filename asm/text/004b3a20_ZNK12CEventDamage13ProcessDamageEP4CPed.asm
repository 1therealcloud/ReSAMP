.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed14RemoveBodyPartEia:near
extern _ZNK12CEventDamage23ComputeBodyPartToRemoveERi:near
public _ZNK12CEventDamage13ProcessDamageEP4CPed
public loc_4b3a4e
.text segment byte public use32 'CODE'
_ZNK12CEventDamage13ProcessDamageEP4CPed:
push ecx
push esi
lea eax, [esp + 4]
push eax
mov esi, ecx
mov dword ptr [esp + 8], 0
call near ptr _ZNK12CEventDamage23ComputeBodyPartToRemoveERi
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_4b3a4e
xor ecx, ecx
mov cl, byte ptr [esi + 024h]
push ecx
mov ecx, dword ptr [esp + 010h]
push eax
call near ptr _ZN4CPed14RemoveBodyPartEia
loc_4b3a4e:
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
