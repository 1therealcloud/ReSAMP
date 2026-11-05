.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CTaskSimpleEvasiveDive9StartAnimEP4CPed:near
public _ZN22CTaskSimpleEvasiveDive10ProcessPedEP4CPed
public loc_657acc
public loc_657add
.text segment byte public use32 'CODE'
_ZN22CTaskSimpleEvasiveDive10ProcessPedEP4CPed:
mov al, byte ptr [ecx + 0Ch]
test al, al
je short loc_657acc
mov al, 1
ret 4
loc_657acc:
mov eax, dword ptr [ecx + 010h]
test eax, eax
jne short loc_657add
mov eax, dword ptr [esp + 4]
push eax
call near ptr _ZN22CTaskSimpleEvasiveDive9StartAnimEP4CPed
loc_657add:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
