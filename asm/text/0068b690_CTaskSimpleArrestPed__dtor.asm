.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN4CPed11SetPedStateE9ePedState:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZNK4CPed8IsPlayerEv:near
extern __vt__CTaskSimpleArrestPed:byte
extern _eh_handler_68b690:near
public CTaskSimpleArrestPed__dtor
public loc_68b6cf
public loc_68b6df
public loc_68b712
.text segment byte public use32 'CODE'
CTaskSimpleArrestPed__dtor:
push -1
push offset _eh_handler_68b690
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
mov edi, ecx
mov dword ptr [esp + 8], edi
mov dword ptr [edi], offset __vt__CTaskSimpleArrestPed
mov ecx, dword ptr [edi + 010h]
test ecx, ecx
mov dword ptr [esp + 014h], 0
je short loc_68b6cf
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
loc_68b6cf:
mov ecx, dword ptr [edi + 8]
test ecx, ecx
lea esi, [edi + 8]
je short loc_68b6df
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_68b6df:
mov eax, dword ptr [edi + 010h]
test eax, eax
je short loc_68b712
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_68b712
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_68b712
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 046Ch]
test ah, 1
je short loc_68b712
cmp dword ptr [ecx + 0530h], 03Fh
jne short loc_68b712
push 032h
call near ptr _ZN4CPed11SetPedStateE9ePedState
loc_68b712:
mov ecx, edi
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
