.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z29GetPlayerRelationshipRecorderv:near
extern _ZN12CLoadMonitor10StartTimerE9ELoadType:near
extern _ZN12CLoadMonitor8EndTimerE9ELoadType:near
extern _ZN12CTaskManager11ManageTasksEv:near
extern _ZN13CEventHandler12HandleEventsEv:near
extern _ZN13CEventScanner13ScanForEventsER4CPed:near
extern _ZN14CEntityScanner22ScanForEntitiesInRangeEiRK4CPed:near
extern _ZN27CPlayerRelationshipRecorder28RecordRelationshipWithPlayerEPK4CPed:near
extern _ZNK4CPed7IsAliveEv:near
extern g_LoadMonitor:byte
extern sub_5ffe60:near
extern sub_6020d0:near
public _ZN16CPedIntelligence7ProcessEv
public loc_608299
.text segment byte public use32 'CODE'
_ZN16CPedIntelligence7ProcessEv:
push esi
push edi
mov esi, ecx
push 0
mov ecx, offset g_LoadMonitor
call near ptr _ZN12CLoadMonitor10StartTimerE9ELoadType
mov eax, dword ptr [esi]
push eax
lea ecx, [esi + 0D4h]
call near ptr sub_5ffe60
mov edi, dword ptr [esi]
mov ecx, edi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_608299
push edi
push 1
lea ecx, [esi + 0124h]
call near ptr _ZN14CEntityScanner22ScanForEntitiesInRangeEiRK4CPed
loc_608299:
mov ecx, dword ptr [esi]
push ecx
lea ecx, [esi + 018Ch]
call near ptr _ZN13CEventScanner13ScanForEventsER4CPed
lea ecx, [esi + 034h]
call near ptr _ZN13CEventHandler12HandleEventsEv
lea ecx, [esi + 4]
call near ptr _ZN12CTaskManager11ManageTasksEv
mov edx, dword ptr [esi]
push edx
call near ptr _Z29GetPlayerRelationshipRecorderv
mov ecx, eax
call near ptr _ZN27CPlayerRelationshipRecorder28RecordRelationshipWithPlayerEPK4CPed
mov ecx, esi
call near ptr sub_6020d0
push 0
mov ecx, offset g_LoadMonitor
call near ptr _ZN12CLoadMonitor8EndTimerE9ELoadType
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
