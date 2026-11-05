.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN20CTaskSimpleArrestPed21FinishAnimArrestPedCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN4CPed11SetPedStateE9ePedState:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZNK4CPed8IsPlayerEv:near
extern sub_5df030:near
public sub_68b7e0
public loc_68b837
public loc_68b84d
public loc_68b868
public loc_68b882
.text segment byte public use32 'CODE'
sub_68b7e0:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 018h]
push 040800000h
push 08Bh
push 0
push eax
mov esi, ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov dword ptr [esi + 010h], eax
or byte ptr [eax + 02Eh], 1
mov ecx, dword ptr [esi + 010h]
push esi
push offset _ZN20CTaskSimpleArrestPed21FinishAnimArrestPedCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov ecx, dword ptr [esi + 8]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_68b837
push 1
push 1
push 1
push 03F800000h
push 0
push 0Dh
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
loc_68b837:
mov ecx, dword ptr [esi + 8]
call near ptr sub_5df030
test al, al
je short loc_68b84d
mov ecx, dword ptr [esi + 8]
push 03Fh
call near ptr _ZN4CPed11SetPedStateE9ePedState
loc_68b84d:
cmp dword ptr [edi + 0598h], 6
jne short loc_68b882
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax + 0598h]
test ecx, ecx
je short loc_68b868
cmp ecx, 1
jne short loc_68b882
loc_68b868:
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax + 8]
test ecx, ecx
jne short loc_68b882
add eax, 8
push eax
mov ecx, edi
mov dword ptr [eax], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_68b882:
mov esi, dword ptr [esi + 8]
or dword ptr [esi + 0474h], 040h
push 031h
mov ecx, edi
call near ptr _ZN4CPed11SetPedStateE9ePedState
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
