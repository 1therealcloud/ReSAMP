.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z29GetPlayerRelationshipRecorderv:near
extern _ZN11CEventGroupD2Ev:near
extern _ZN12CTaskManagerD2Ev:near
extern _ZN13CEventHandlerD2Ev:near
extern _ZN14CEntityScanner5ClearEv:near
extern _ZN27CPlayerRelationshipRecorder27ClearRelationshipWithPlayerEPK4CPed:near
extern _ZTV14CEntityScanner:byte
extern _eh_handler_607300:near
public _ZN16CPedIntelligenceD2Ev
.text segment byte public use32 'CODE'
_ZN16CPedIntelligenceD2Ev:
push -1
push offset _eh_handler_607300
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov eax, dword ptr [esi]
push eax
mov dword ptr [esp + 014h], 4
call near ptr _Z29GetPlayerRelationshipRecorderv
mov ecx, eax
call near ptr _ZN27CPlayerRelationshipRecorder27ClearRelationshipWithPlayerEPK4CPed
lea ecx, [esi + 0124h]
mov byte ptr [esp + 010h], 3
mov dword ptr [ecx], offset _ZTV14CEntityScanner
call near ptr _ZN14CEntityScanner5ClearEv
lea ecx, [esi + 0D4h]
mov byte ptr [esp + 010h], 2
mov dword ptr [ecx], offset _ZTV14CEntityScanner
call near ptr _ZN14CEntityScanner5ClearEv
lea ecx, [esi + 068h]
mov byte ptr [esp + 010h], 1
call near ptr _ZN11CEventGroupD2Ev
lea ecx, [esi + 034h]
mov byte ptr [esp + 010h], 0
call near ptr _ZN13CEventHandlerD2Ev
lea ecx, [esi + 4]
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskManagerD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
