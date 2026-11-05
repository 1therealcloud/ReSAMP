.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z16FindPlayerWantedi:near
extern _ZN4CPedD2Ev:near
extern _ZN7CCopPed20ClearCriminalsToKillEv:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN7CWanted16RemovePursuitCopEP7CCopPed:near
extern _ZTV7CCopPed:byte
extern _eh_handler_5de0d0:near
public _ZN7CCopPedD2Ev
public loc_5de11b
public loc_5de131
.text segment byte public use32 'CODE'
_ZN7CCopPedD2Ev:
push -1
push offset _eh_handler_5de0d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV7CCopPed
push -1
mov dword ptr [esp + 014h], 0
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_5de11b
push esi
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
mov ecx, eax
call near ptr _ZN7CWanted16RemovePursuitCopEP7CCopPed
loc_5de11b:
mov ecx, dword ptr [esi + 07A8h]
test ecx, ecx
lea eax, [esi + 07A8h]
je short loc_5de131
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5de131:
mov ecx, esi
call near ptr _ZN7CCopPed20ClearCriminalsToKillEv
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN4CPedD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
