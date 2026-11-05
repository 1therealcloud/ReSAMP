.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16FindPlayerWantedi:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN22CTaskSimpleEvasiveDive23FinishAnimEvasiveDiveCBEP21CAnimBlendAssociationPv:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN7CWanted25RegisterCrime_ImmediatelyE10eCrimeTypeRK7CVectorjb:near
extern _ZNK4CPed8IsPlayerEv:near
public _ZN22CTaskSimpleEvasiveDive9StartAnimEP4CPed
public loc_655f92
public loc_655f95
public loc_655fb8
public loc_655fbb
public loc_655fd2
.text segment byte public use32 'CODE'
_ZN22CTaskSimpleEvasiveDive9StartAnimEP4CPed:
push esi
mov esi, dword ptr [esp + 8]
push edi
push 0
push 0
push 0
push 03F800000h
push 0
mov edi, ecx
push 04Ah
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
mov eax, dword ptr [esi + 018h]
push 041000000h
push 07Fh
push 0
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push edi
push offset _ZN22CTaskSimpleEvasiveDive23FinishAnimEvasiveDiveCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [edi + 010h], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov edi, dword ptr [edi + 8]
test edi, edi
je short loc_655fd2
cmp dword ptr [esi + 0598h], 6
jne short loc_655fd2
mov ecx, dword ptr [edi + 0460h]
test ecx, ecx
je short loc_655fd2
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_655fd2
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_655f92
add eax, 030h
jmp short loc_655f95
loc_655f92:
lea eax, [esi + 4]
loc_655f95:
push 0
push esi
push eax
push 8
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
mov ecx, eax
call near ptr _ZN7CWanted25RegisterCrime_ImmediatelyE10eCrimeTypeRK7CVectorjb
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_655fb8
add eax, 030h
jmp short loc_655fbb
loc_655fb8:
lea eax, [esi + 4]
loc_655fbb:
push 0
push esi
push eax
push 9
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
mov ecx, eax
call near ptr _ZN7CWanted25RegisterCrime_ImmediatelyE10eCrimeTypeRK7CVectorjb
loc_655fd2:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
