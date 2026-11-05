.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV16CTaskSimpleFight:byte
extern _eh_handler_61c530:near
public _ZN16CTaskSimpleFightD2Ev
public loc_61c56b
public loc_61c57e
public loc_61c591
public loc_61c5c1
.text segment byte public use32 'CODE'
_ZN16CTaskSimpleFightD2Ev:
push -1
push offset _eh_handler_61c530
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV16CTaskSimpleFight
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
lea eax, [esi + 018h]
mov dword ptr [esp + 010h], 0
je short loc_61c56b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_61c56b:
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
je short loc_61c57e
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
loc_61c57e:
mov ecx, dword ptr [esi + 020h]
test ecx, ecx
je short loc_61c591
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
loc_61c591:
mov al, byte ptr [esi + 0Ah]
test al, al
je short loc_61c5c1
mov eax, dword ptr [esi + 0Ch]
cmp eax, 021h
je short loc_61c5c1
mov ecx, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
lea eax, [eax + eax*4]
mov eax, dword ptr [ecx + eax*4]
sub eax, offset _ZN12CAnimManager14ms_aAnimBlocksE
sar eax, 5
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 4
mov byte ptr [esi + 0Ah], 0
loc_61c5c1:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
