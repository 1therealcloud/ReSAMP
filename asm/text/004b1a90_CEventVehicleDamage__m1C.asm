.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZNK4CPed8IsPlayerEv:near
public CEventVehicleDamage__m1C
public loc_4b1aac
public loc_4b1ad1
public loc_4b1ad5
.text segment byte public use32 'CODE'
CEventVehicleDamage__m1C:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
je short loc_4b1ad5
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 3
jne short loc_4b1aac
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_4b1ad1
loc_4b1aac:
mov ecx, dword ptr [esi + 018h]
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 2
jne short loc_4b1ad5
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [ecx + 0460h]
add esp, 4
cmp edx, eax
jne short loc_4b1ad5
loc_4b1ad1:
mov al, 1
pop esi
ret
loc_4b1ad5:
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
