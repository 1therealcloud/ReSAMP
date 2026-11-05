.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZNK4CPed8IsPlayerEv:near
public _ZNK12CEventDamage15IsCriminalEventEv
public loc_4adaac
public loc_4adad1
public loc_4adad5
.text segment byte public use32 'CODE'
_ZNK12CEventDamage15IsCriminalEventEv:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_4adad5
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 3
jne short loc_4adaac
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_4adad1
loc_4adaac:
mov ecx, dword ptr [esi + 014h]
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 2
jne short loc_4adad5
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [ecx + 0460h]
add esp, 4
cmp edx, eax
jne short loc_4adad5
loc_4adad1:
mov al, 1
pop esi
ret
loc_4adad5:
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
