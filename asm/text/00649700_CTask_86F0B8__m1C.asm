.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK4CPed8IsPlayerEv:near
public CTask_86F0B8__m1C
public loc_649715
public loc_64971b
public loc_649748
public loc_649781
.text segment byte public use32 'CODE'
CTask_86F0B8__m1C:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
push 1
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov eax, dword ptr [esi + 8]
test eax, eax
jne short loc_64971b
loc_649715:
mov al, 1
pop esi
ret 4
loc_64971b:
mov eax, dword ptr [eax + 047Ch]
push 0320h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_649748
mov edx, dword ptr [esi + 8]
mov byte ptr [esi + 0Ch], 1
mov eax, dword ptr [edx + 046Ch]
shr eax, 8
and al, 1
pop esi
ret 4
loc_649748:
mov al, byte ptr [esi + 0Ch]
test al, al
jne short loc_649715
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [eax + 047Ch]
push 0327h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_649715
mov ecx, dword ptr [esi + 8]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_649781
mov ecx, dword ptr [esi + 8]
test byte ptr [ecx + 0478h], 8
jne short loc_649715
loc_649781:
mov edx, dword ptr [esi + 8]
mov eax, dword ptr [edx + 046Ch]
shr eax, 8
and al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
