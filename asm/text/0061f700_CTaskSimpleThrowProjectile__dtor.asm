.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTaskSimpleThrowProjectile:byte
extern _eh_handler_61f700:near
public CTaskSimpleThrowProjectile__dtor
public loc_61f745
public loc_61f755
.text segment byte public use32 'CODE'
CTaskSimpleThrowProjectile__dtor:
push -1
push offset _eh_handler_61f700
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTaskSimpleThrowProjectile
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
mov dword ptr [esp + 010h], 0
je short loc_61f745
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 0Ch], 0
loc_61f745:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
lea eax, [esi + 010h]
je short loc_61f755
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_61f755:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
