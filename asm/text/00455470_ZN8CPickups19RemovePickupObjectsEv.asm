.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld6RemoveEP7CEntity:near
extern unk_9788c4:byte
extern unk_97d644:byte
public _ZN8CPickups19RemovePickupObjectsEv
public loc_455476
public loc_45549c
public loc_4554a2
public loc_4554a6
.text segment byte public use32 'CODE'
_ZN8CPickups19RemovePickupObjectsEv:
push esi
mov esi, offset unk_9788c4
loc_455476:
mov al, byte ptr [esi + 018h]
test al, al
je short loc_4554a6
mov eax, dword ptr [esi]
test eax, eax
je short loc_4554a6
test eax, eax
je short loc_4554a2
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi]
add esp, 4
test ecx, ecx
je short loc_45549c
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_45549c:
mov dword ptr [esi], 0
loc_4554a2:
and byte ptr [esi + 019h], 0F7h
loc_4554a6:
add esi, 020h
cmp esi, offset unk_97d644
jl short loc_455476
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
