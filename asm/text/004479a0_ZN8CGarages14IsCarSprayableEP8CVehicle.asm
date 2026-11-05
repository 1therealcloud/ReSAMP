.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK8CVehicle23IsLawEnforcementVehicleEv:near
public _ZN8CGarages14IsCarSprayableEP8CVehicle
public loc_4479d2
public loc_4479dc
public loc_4479e2
.text segment byte public use32 'CODE'
_ZN8CGarages14IsCarSprayableEP8CVehicle:
push esi
mov esi, dword ptr [esp + 8]
mov ecx, esi
call near ptr _ZNK8CVehicle23IsLawEnforcementVehicleEv
test al, al
jne short loc_4479e2
cmp dword ptr [esi + 0594h], 0Ah
je short loc_4479e2
movsx eax, word ptr [esi + 022h]
cmp eax, 01AFh
ja short loc_4479d2
je short loc_4479e2
sub eax, 0197h
je short loc_4479e2
sub eax, 9
jmp short loc_4479dc
loc_4479d2:
cmp eax, 01B5h
je short loc_4479e2
cmp eax, -2
loc_4479dc:
je short loc_4479e2
mov al, 1
pop esi
ret
loc_4479e2:
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
