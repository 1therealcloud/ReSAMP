.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTask_86D820:byte
extern _eh_handler_620370:near
public _CTask_86D820__destructor
public loc_6203b8
public loc_6203c8
.text segment byte public use32 'CODE'
_CTask_86D820__destructor:
push -1
push offset _eh_handler_620370
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTask_86D820
mov eax, dword ptr [esi + 0Ch]
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_6203b8
push 0
mov dword ptr [eax + 01Ch], 0C0800000h
mov ecx, dword ptr [esi + 0Ch]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
loc_6203b8:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
lea eax, [esi + 8]
je short loc_6203c8
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_6203c8:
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
