.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN28CTaskUtilityLineUpPedWithCarD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZdlPv:near
extern __vt__CTask_86EFAC:byte
extern _eh_handler_648c40:near
public CTask_86EFAC__destructor
public loc_648c7b
public loc_648c8b
public loc_648ca3
public loc_648cb7
.text segment byte public use32 'CODE'
CTask_86EFAC__destructor:
push -1
push offset _eh_handler_648c40
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTask_86EFAC
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [esi + 014h]
mov dword ptr [esp + 010h], 0
je short loc_648c7b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_648c7b:
mov ecx, dword ptr [esi + 020h]
test ecx, ecx
lea eax, [esi + 020h]
je short loc_648c8b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_648c8b:
push edi
mov edi, dword ptr [esi + 028h]
test edi, edi
je short loc_648ca3
mov ecx, edi
call near ptr _ZN28CTaskUtilityLineUpPedWithCarD2Ev
push edi
call near ptr _ZdlPv
add esp, 4
loc_648ca3:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
pop edi
je short loc_648cb7
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
loc_648cb7:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
