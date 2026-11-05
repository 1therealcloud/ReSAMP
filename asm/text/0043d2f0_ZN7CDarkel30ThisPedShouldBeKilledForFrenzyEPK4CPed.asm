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
public _ZN7CDarkel30ThisPedShouldBeKilledForFrenzyEPK4CPed
public loc_43d302
public loc_43d331
public loc_43d343
.text segment byte public use32 'CODE'
_ZN7CDarkel30ThisPedShouldBeKilledForFrenzyEPK4CPed:
mov ax, word ptr ds:[_ZN7CDarkel6StatusE]
cmp ax, 1
je short loc_43d302
cmp ax, 4
jne short loc_43d343
loc_43d302:
mov ecx, dword ptr ds:[_ZN7CDarkel11ModelToKillE]
cmp ecx, -1
mov edx, dword ptr [esp + 4]
je short loc_43d331
movsx eax, word ptr [edx + 022h]
cmp eax, ecx
je short loc_43d331
cmp eax, dword ptr ds:[_ZN7CDarkel12ModelToKill2E]
je short loc_43d331
cmp eax, dword ptr ds:[_ZN7CDarkel12ModelToKill3E]
je short loc_43d331
cmp eax, dword ptr ds:[_ZN7CDarkel12ModelToKill4E]
jne short loc_43d343
loc_43d331:
mov eax, dword ptr [edx + 0598h]
test eax, eax
je short loc_43d343
cmp eax, 1
je short loc_43d343
mov al, 1
ret
loc_43d343:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
