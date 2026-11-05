.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV22CTaskSimpleGangDriveBy:byte
extern _eh_handler_6218c0:near
public _ZN22CTaskSimpleGangDriveByD2Ev
public loc_621912
public loc_621925
public loc_621935
.text segment byte public use32 'CODE'
_ZN22CTaskSimpleGangDriveByD2Ev:
push -1
push offset _eh_handler_6218c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV22CTaskSimpleGangDriveBy
mov al, byte ptr [esi + 9]
test al, al
mov dword ptr [esp + 010h], 0
je short loc_621912
mov eax, dword ptr [esi + 028h]
mov ecx, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
lea eax, [eax + eax*4]
mov eax, dword ptr [ecx + eax*4]
sub eax, offset _ZN12CAnimManager14ms_aAnimBlocksE
sar eax, 5
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 4
loc_621912:
mov ecx, dword ptr [esi + 02Ch]
test ecx, ecx
je short loc_621925
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
loc_621925:
mov ecx, dword ptr [esi + 034h]
test ecx, ecx
lea eax, [esi + 034h]
je short loc_621935
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_621935:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
