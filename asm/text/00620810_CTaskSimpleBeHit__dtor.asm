.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTaskSimpleBeHit:byte
extern _eh_handler_620810:near
public CTaskSimpleBeHit__dtor
public loc_620858
public loc_620868
.text segment byte public use32 'CODE'
CTaskSimpleBeHit__dtor:
push -1
push offset _eh_handler_620810
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTaskSimpleBeHit
mov eax, dword ptr [esi + 024h]
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_620858
push 0
mov dword ptr [eax + 01Ch], 0C0800000h
mov ecx, dword ptr [esi + 024h]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
loc_620858:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
lea eax, [esi + 8]
je short loc_620868
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_620868:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
