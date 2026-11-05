.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK4CPed7IsAliveEv:near
public CEventFireNearby__m14
public loc_4b1fb2
.text segment byte public use32 'CODE'
CEventFireNearby__m14:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 047Ch]
push 025Ch
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_4b1fb2
xor al, al
pop esi
ret 4
loc_4b1fb2:
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
pop esi
ret 4
db 090h,090h,090h
.text ends
end
