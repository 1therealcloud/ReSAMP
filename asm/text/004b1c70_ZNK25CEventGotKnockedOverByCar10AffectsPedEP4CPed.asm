.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
public _ZNK25CEventGotKnockedOverByCar10AffectsPedEP4CPed
public loc_4b1c7c
public loc_4b1c92
.text segment byte public use32 'CODE'
_ZNK25CEventGotKnockedOverByCar10AffectsPedEP4CPed:
mov eax, dword ptr [ecx + 014h]
test eax, eax
jne short loc_4b1c7c
xor al, al
ret 4
loc_4b1c7c:
push esi
mov esi, dword ptr [esp + 8]
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4b1c92
xor al, al
pop esi
ret 4
loc_4b1c92:
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
pop esi
ret 4
db 090h,090h,090h
.text ends
end
