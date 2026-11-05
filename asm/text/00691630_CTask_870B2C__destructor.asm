.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTask_870B2C:byte
extern _eh_handler_691630:near
public CTask_870B2C__destructor
public loc_69168b
public loc_69168c
public loc_69169f
public loc_6916b7
.text segment byte public use32 'CODE'
CTask_870B2C__destructor:
push -1
push offset _eh_handler_691630
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push edi
mov edi, ecx
mov dword ptr [esp + 4], edi
mov dword ptr [edi], offset __vt__CTask_870B2C
mov al, byte ptr [edi + 035h]
test al, al
mov dword ptr [esp + 010h], 0
jne short loc_69168c
mov eax, dword ptr [edi + 8]
test eax, eax
push esi
lea esi, [edi + 8]
je short loc_69168b
and dword ptr [eax + 01Ch], 0FFFFFBFFh
mov ecx, dword ptr [esi]
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov eax, dword ptr [esi]
or dword ptr [eax + 01Ch], 0800h
mov dword ptr [esi], 0
loc_69168b:
pop esi
loc_69168c:
mov ecx, dword ptr [edi + 038h]
test ecx, ecx
je short loc_69169f
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
loc_69169f:
mov eax, dword ptr [edi + 02Ch]
test eax, eax
je short loc_6916b7
sub eax, offset _ZN12CAnimManager14ms_aAnimBlocksE
sar eax, 5
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 4
loc_6916b7:
mov ecx, edi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
