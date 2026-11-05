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
extern _ZN8CVehicle20ClearGettingOutFlagsEh:near
extern _ZTV19CTaskSimpleCarDrive:byte
extern _ZdlPv:near
extern _eh_handler_63c460:near
public _ZN19CTaskSimpleCarDriveD2Ev
public loc_63c49c
public loc_63c4bb
public loc_63c4de
.text segment byte public use32 'CODE'
_ZN19CTaskSimpleCarDriveD2Ev:
push -1
push offset _eh_handler_63c460
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset _ZTV19CTaskSimpleCarDrive
mov ecx, dword ptr [esi + 8]
test ecx, ecx
lea ebx, [esi + 8]
mov dword ptr [esp + 014h], 0
je short loc_63c49c
push ebx
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_63c49c:
push edi
mov edi, dword ptr [esi + 010h]
test edi, edi
je short loc_63c4bb
mov ecx, edi
call near ptr _ZN28CTaskUtilityLineUpPedWithCarD2Ev
push edi
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 010h], 0
loc_63c4bb:
test byte ptr [esi + 05Ch], 020h
pop edi
je short loc_63c4de
mov ecx, dword ptr [esi + 0Ch]
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov ecx, dword ptr [ebx]
test ecx, ecx
je short loc_63c4de
push 1
call near ptr _ZN8CVehicle20ClearGettingOutFlagsEh
loc_63c4de:
mov ecx, esi
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 0Ch]
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h
.text ends
end
