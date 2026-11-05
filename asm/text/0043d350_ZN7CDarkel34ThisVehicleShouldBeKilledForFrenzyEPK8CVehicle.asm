.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CDarkel11ModelToKillE:byte
extern _ZN7CDarkel12ModelToKill2E:byte
extern _ZN7CDarkel12ModelToKill3E:byte
extern _ZN7CDarkel12ModelToKill4E:byte
extern _ZN7CDarkel6StatusE:byte
public _ZN7CDarkel34ThisVehicleShouldBeKilledForFrenzyEPK8CVehicle
public loc_43d362
public loc_43d39f
public loc_43d3a2
.text segment byte public use32 'CODE'
_ZN7CDarkel34ThisVehicleShouldBeKilledForFrenzyEPK8CVehicle:
mov ax, word ptr ds:[_ZN7CDarkel6StatusE]
cmp ax, 1
je short loc_43d362
cmp ax, 4
jne short loc_43d39f
loc_43d362:
mov ecx, dword ptr ds:[_ZN7CDarkel11ModelToKillE]
cmp ecx, -2
je short loc_43d3a2
mov edx, dword ptr [esp + 4]
movsx eax, word ptr [edx + 022h]
cmp eax, ecx
je short loc_43d3a2
cmp eax, dword ptr ds:[_ZN7CDarkel12ModelToKill2E]
je short loc_43d3a2
cmp eax, dword ptr ds:[_ZN7CDarkel12ModelToKill3E]
je short loc_43d3a2
cmp eax, dword ptr ds:[_ZN7CDarkel12ModelToKill4E]
je short loc_43d3a2
cmp ecx, -3
jne short loc_43d39f
cmp dword ptr [edx + 0594h], 9
je short loc_43d3a2
loc_43d39f:
xor al, al
ret
loc_43d3a2:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
