.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTaskSimpleCarOpenDoorFromOutside:byte
extern _eh_handler_645ee0:near
public CTaskSimpleCarOpenDoorFromOutside__dtor
public loc_645f1b
public loc_645f2e
public loc_645f56
.text segment byte public use32 'CODE'
CTaskSimpleCarOpenDoorFromOutside__dtor:
push -1
push offset _eh_handler_645ee0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTaskSimpleCarOpenDoorFromOutside
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
lea eax, [esi + 010h]
mov dword ptr [esp + 010h], 0
je short loc_645f1b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_645f1b:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_645f2e
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
loc_645f2e:
mov al, byte ptr [esi + 019h]
test al, al
je short loc_645f56
push -1
mov byte ptr [esi + 019h], 0
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0474h]
add eax, 0474h
add esp, 4
or ecx, 04000000h
mov dword ptr [eax], ecx
loc_645f56:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
