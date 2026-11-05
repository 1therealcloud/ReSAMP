.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CTaskSimpleUseGun9ClearAnimEP4CPed:near
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
public _ZN16CPedIntelligence22ClearTaskDuckSecondaryEv
public loc_6013d0
public loc_6013d7
public loc_601419
.text segment byte public use32 'CODE'
_ZN16CPedIntelligence22ClearTaskDuckSecondaryEv:
push esi
push edi
mov edi, ecx
lea esi, [edi + 4]
push 1
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_601419
push 1
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ecx, dword ptr [edi]
mov edx, dword ptr [eax]
push 0
push 0
push ecx
mov ecx, eax
call dword ptr [edx + 018h]
mov ecx, dword ptr [edi]
mov eax, dword ptr [ecx + 0480h]
test eax, eax
je short loc_6013d0
mov dword ptr [eax + 014h], 0
jmp short loc_6013d7
loc_6013d0:
push 1
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
loc_6013d7:
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_601419
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03F9h
jne short loc_601419
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_601419
mov eax, dword ptr [edi]
push eax
mov ecx, edi
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
mov ecx, eax
call near ptr _ZN17CTaskSimpleUseGun9ClearAnimEP4CPed
loc_601419:
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
