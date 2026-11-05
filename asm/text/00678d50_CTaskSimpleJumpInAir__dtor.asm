.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTaskSimpleJumpInAir:byte
extern _eh_handler_678d50:near
public CTaskSimpleJumpInAir__dtor
public loc_678d8e
public loc_678d9e
.text segment byte public use32 'CODE'
CTaskSimpleJumpInAir__dtor:
push -1
push offset _eh_handler_678d50
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTaskSimpleJumpInAir
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
mov dword ptr [esp + 010h], 0
je short loc_678d8e
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
loc_678d8e:
mov ecx, dword ptr [esi + 038h]
test ecx, ecx
lea eax, [esi + 038h]
je short loc_678d9e
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_678d9e:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
