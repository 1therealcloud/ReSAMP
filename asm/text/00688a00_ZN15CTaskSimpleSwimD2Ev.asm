.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV15CTaskSimpleSwim:byte
extern _eh_handler_688a00:near
public _ZN15CTaskSimpleSwimD2Ev
public loc_688a4e
public loc_688a5e
public loc_688a6e
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleSwimD2Ev:
push -1
push offset _eh_handler_688a00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV15CTaskSimpleSwim
mov al, byte ptr [esi + 9]
test al, al
mov dword ptr [esp + 010h], 0
je short loc_688a4e
mov eax, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
mov eax, dword ptr [eax + 058Ch]
sub eax, offset _ZN12CAnimManager14ms_aAnimBlocksE
sar eax, 5
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 4
loc_688a4e:
mov ecx, dword ptr [esi + 038h]
test ecx, ecx
lea eax, [esi + 038h]
je short loc_688a5e
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_688a5e:
mov ecx, dword ptr [esi + 020h]
test ecx, ecx
lea eax, [esi + 020h]
je short loc_688a6e
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_688a6e:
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
