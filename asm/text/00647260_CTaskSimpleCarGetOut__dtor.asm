.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTaskSimpleCarGetOut:byte
extern _eh_handler_647260:near
public CTaskSimpleCarGetOut__dtor
public loc_64729b
public loc_6472ae
.text segment byte public use32 'CODE'
CTaskSimpleCarGetOut__dtor:
push -1
push offset _eh_handler_647260
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTaskSimpleCarGetOut
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [esi + 014h]
mov dword ptr [esp + 010h], 0
je short loc_64729b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_64729b:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_6472ae
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
loc_6472ae:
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
