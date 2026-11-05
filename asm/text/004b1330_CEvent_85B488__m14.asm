.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK4CPed7IsAliveEv:near
public CEvent_85B488__m14
public loc_4b1360
public loc_4b1366
.text segment byte public use32 'CODE'
CEvent_85B488__m14:
push esi
mov esi, dword ptr [esp + 8]
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_4b1360
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je short loc_4b1366
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0D0h
jne short loc_4b1366
loc_4b1360:
xor al, al
pop esi
ret 4
loc_4b1366:
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
