.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlayerPed15SetRealMoveAnimEv:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN14CBaseModelInfo6AddRefEv:near
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZNK4CPed8IsPlayerEv:near
extern unk_8e69b8:byte
extern unk_a9b690:byte
public _ZN18CTaskSimpleJetPack12ProcessAnimsEP4CPed
public loc_67b5dd
public loc_67b5fd
public loc_67b60a
public loc_67b62f
public loc_67b652
.text segment byte public use32 'CODE'
_ZN18CTaskSimpleJetPack12ProcessAnimsEP4CPed:
cmp byte ptr ds:[unk_8e69b8], 1
push esi
mov esi, ecx
je short loc_67b5dd
push 8
push 0172h
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
jmp short loc_67b5fd
loc_67b5dd:
mov eax, dword ptr [esi + 040h]
test eax, eax
jne short loc_67b60a
push edi
mov edi, dword ptr ds:[unk_a9b690]
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 02Ch]
mov ecx, edi
mov dword ptr [esi + 040h], eax
call near ptr _ZN14CBaseModelInfo6AddRefEv
pop edi
loc_67b5fd:
mov eax, dword ptr [esi + 040h]
test eax, eax
jne short loc_67b60a
xor al, al
pop esi
ret 4
loc_67b60a:
mov esi, dword ptr [esp + 8]
test byte ptr [esi + 046Ch], 1
je short loc_67b62f
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_67b652
mov ecx, esi
call near ptr _ZN10CPlayerPed15SetRealMoveAnimEv
mov al, 1
pop esi
ret 4
loc_67b62f:
mov ecx, dword ptr [esi + 04D4h]
mov edx, dword ptr [esi + 018h]
push 040800000h
push 3
push ecx
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push 1
mov ecx, esi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
loc_67b652:
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
