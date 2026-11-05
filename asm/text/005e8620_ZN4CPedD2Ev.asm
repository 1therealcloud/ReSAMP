.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming28SetMissionDoesntRequireModelEi:near
extern _ZN11CCoverPoint23ReleaseCoverPointForPedEP4CPed:near
extern _ZN11CPopulation14UpdatePedCountEP4CPedh:near
extern _ZN11CPopulation16NumMiamiViceCopsE:byte
extern _ZN11CTheScripts16ScriptsForBrainsE:byte
extern _ZN11CTheScripts36RemoveFromWaitingForScriptBrainArrayEP7CEntitys:near
extern _ZN14CConversations24RemoveConversationForPedEP4CPed:near
extern _ZN16CPedIntelligenceD2Ev:near
extern _ZN16CPedIntelligencedlEPv:near
extern _ZN17CAEPedAudioEntity9TerminateEv:near
extern _ZN17CAEPedAudioEntityD2Ev:near
extern _ZN23CAEPedWeaponAudioEntity9TerminateEv:near
extern _ZN4CPed12ClearWeaponsEv:near
extern _ZN5CFire10ExtinguishEv:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CRadar18ClearBlipForEntityE9eBlipTypei:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN7CReplay16RecordPedDeletedEP4CPed:near
extern _ZN7CWeaponD2Ev:near
extern _ZN8CAESoundD2Ev:near
extern _ZN9CPhysicalD2Ev:near
extern _ZTV14CAEAudioEntity:byte
extern _ZTV4CPed:byte
extern __vector_destructor:near
extern _eh_handler_5e8620:near
public _ZN4CPedD2Ev
public loc_5e86ae
public loc_5e8704
public loc_5e8719
public loc_5e8733
public loc_5e8749
public loc_5e879f
public loc_5e87b5
.text segment byte public use32 'CODE'
_ZN4CPedD2Ev:
push -1
push offset _eh_handler_5e8620
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 8
push ebx
push ebp
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 014h], esi
mov dword ptr [esi], offset _ZTV4CPed
push esi
mov dword ptr [esp + 024h], 4
call near ptr _ZN7CReplay16RecordPedDeletedEP4CPed
mov al, byte ptr [esi + 0477h]
add esp, 4
test al, 1
je short loc_5e86ae
movsx eax, word ptr [esi + 0794h]
lea eax, [eax + eax*4]
movsx eax, word ptr [eax*4 + _ZN11CTheScripts16ScriptsForBrainsE]
add eax, 06676h
push eax
call near ptr _ZN10CStreaming28SetMissionDoesntRequireModelEi
mov edi, dword ptr [esi + 0474h]
xor ecx, ecx
mov cx, word ptr [esi + 0794h]
and edi, 0FEFFFFFFh
mov dword ptr [esi + 0474h], edi
push ecx
push esi
call near ptr _ZN11CTheScripts36RemoveFromWaitingForScriptBrainArrayEP7CEntitys
add esp, 0Ch
mov word ptr [esi + 0794h], 0FFFFh
loc_5e86ae:
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edx, dword ptr [edi]
mov ecx, esi
sub ecx, edx
mov eax, 041EE7CA7h
imul ecx
mov ecx, dword ptr [edi + 4]
sar edx, 9
mov eax, edx
shr eax, 01Fh
add edx, eax
movzx eax, byte ptr [ecx + edx*1]
shl edx, 8
add eax, edx
push eax
push 2
call near ptr _ZN6CRadar18ClearBlipForEntityE9eBlipTypei
push esi
call near ptr _ZN14CConversations24RemoveConversationForPedEP4CPed
mov ecx, dword ptr [esi + 058Ch]
lea edi, [esi + 058Ch]
add esp, 010h
test ecx, ecx
je short loc_5e8704
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5e8704:
mov ecx, dword ptr [esi + 0730h]
test ecx, ecx
mov dword ptr [edi], 0
je short loc_5e8719
call near ptr _ZN5CFire10ExtinguishEv
loc_5e8719:
mov ecx, dword ptr [esi + 0788h]
test ecx, ecx
je short loc_5e8733
push esi
call near ptr _ZN11CCoverPoint23ReleaseCoverPointForPedEP4CPed
mov dword ptr [esi + 0788h], 0
loc_5e8733:
mov ecx, esi
call near ptr _ZN4CPed12ClearWeaponsEv
test byte ptr [esi + 0472h], 1
je short loc_5e8749
dec dword ptr ds:[_ZN11CPopulation16NumMiamiViceCopsE]
loc_5e8749:
push 1
push esi
call near ptr _ZN11CPopulation14UpdatePedCountEP4CPedh
mov edx, dword ptr [esi + 0294h]
lea edi, [esi + 0294h]
add esp, 8
mov ecx, edi
call dword ptr [edx + 8]
lea ebp, [esi + 0394h]
mov ecx, ebp
call near ptr _ZN23CAEPedWeaponAudioEntity9TerminateEv
lea ebx, [esi + 0138h]
mov ecx, ebx
call near ptr _ZN17CAEPedAudioEntity9TerminateEv
mov ecx, dword ptr [esi + 047Ch]
test ecx, ecx
mov dword ptr [esp + 010h], ecx
je short loc_5e879f
call near ptr _ZN16CPedIntelligenceD2Ev
mov eax, dword ptr [esp + 010h]
push eax
call near ptr _ZN16CPedIntelligencedlEPv
add esp, 4
loc_5e879f:
mov ecx, dword ptr [esi + 0738h]
test ecx, ecx
lea eax, [esi + 0738h]
je short loc_5e87b5
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5e87b5:
push offset _ZN7CWeaponD2Ev
push 0Dh
push 01Ch
lea ecx, [esi + 05A0h]
push ecx
mov byte ptr [esp + 030h], 3
call near ptr __vector_destructor
lea ecx, [ebp + 8]
mov byte ptr [esp + 020h], 2
mov dword ptr [ebp], offset _ZTV14CAEAudioEntity
call near ptr _ZN8CAESoundD2Ev
lea ecx, [edi + 8]
mov byte ptr [esp + 020h], 1
mov dword ptr [edi], offset _ZTV14CAEAudioEntity
call near ptr _ZN8CAESoundD2Ev
mov ecx, ebx
mov byte ptr [esp + 020h], 0
call near ptr _ZN17CAEPedAudioEntityD2Ev
mov ecx, esi
mov dword ptr [esp + 020h], 0FFFFFFFFh
call near ptr _ZN9CPhysicalD2Ev
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
