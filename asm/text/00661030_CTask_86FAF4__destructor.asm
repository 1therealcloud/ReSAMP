.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTask_86FAF4:byte
extern _eh_handler_661030:near
public CTask_86FAF4__destructor
public loc_66106b
public loc_66107e
.text segment byte public use32 'CODE'
CTask_86FAF4__destructor:
push -1
push offset _eh_handler_661030
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTask_86FAF4
mov ecx, dword ptr [esi + 8]
test ecx, ecx
lea eax, [esi + 8]
mov dword ptr [esp + 010h], 0
je short loc_66106b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_66106b:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_66107e
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
loc_66107e:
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
