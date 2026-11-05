.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV17CTaskSimpleUseGun:byte
extern _eh_handler_61df30:near
public _ZN17CTaskSimpleUseGunD2Ev
public loc_61df6b
public loc_61df7e
.text segment byte public use32 'CODE'
_ZN17CTaskSimpleUseGunD2Ev:
push -1
push offset _eh_handler_61df30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV17CTaskSimpleUseGun
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
lea eax, [esi + 01Ch]
mov dword ptr [esp + 010h], 0
je short loc_61df6b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_61df6b:
mov ecx, dword ptr [esi + 02Ch]
test ecx, ecx
je short loc_61df7e
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
loc_61df7e:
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
