.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN10CGameLogic9GameStateE:byte
extern _ZN4CPed14IsPedInControlEv:near
extern _ZNK11CEventGroup14GetEventOfTypeEi:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZNK4CPed7IsAliveEv:near
public _ZN10CPlayerPed21CanPlayerStartMissionEv
public loc_6095b9
public loc_6095e2
public loc_609619
.text segment byte public use32 'CODE'
_ZN10CPlayerPed21CanPlayerStartMissionEv:
mov al, byte ptr ds:[_ZN10CGameLogic9GameStateE]
test al, al
push esi
mov esi, ecx
jne short loc_609619
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
jne short loc_609619
mov ecx, esi
call near ptr _ZN4CPed14IsPedInControlEv
test al, al
jne short loc_6095b9
cmp dword ptr [esi + 0530h], 032h
jne short loc_609619
loc_6095b9:
mov eax, dword ptr [esi + 047Ch]
mov ecx, dword ptr [eax + 4]
test ecx, ecx
jne short loc_609619
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
jne short loc_609619
mov eax, dword ptr [eax + 010h]
test eax, eax
je short loc_6095e2
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 02C5h
jne short loc_609619
loc_6095e2:
mov eax, dword ptr [esi + 047Ch]
push 0
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
jne short loc_609619
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_609619
mov esi, dword ptr [esi + 047Ch]
push 020h
lea ecx, [esi + 068h]
call near ptr _ZNK11CEventGroup14GetEventOfTypeEi
neg eax
sbb al, al
inc al
pop esi
ret
loc_609619:
xor al, al
pop esi
ret
db 090h,090h,090h
.text ends
end
