.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12StatTypesIntE:byte
extern _ZN6CStats12m_FatCounterE:byte
extern _ZN6CStats13m_BikeCounterE:byte
extern _ZN6CStats13m_BoatCounterE:byte
extern _ZN6CStats14StatTypesFloatE:byte
extern _ZN6CStats15m_FlyingCounterE:byte
extern _ZN6CStats16m_DrivingCounterE:byte
extern _ZN6CStats16m_RunningCounterE:byte
extern _ZN6CStats20CheckForStatsMessageEb:near
extern _ZN6CStats20PedsKilledOfThisTypeE:byte
extern _ZN6CStats20m_SwimStaminaCounterE:byte
extern _ZN6CStats21LastMissionPassedNameE:byte
extern _ZN6CStats21TimesMissionAttemptedE:byte
extern _ZN6CStats21m_CycleStaminaCounterE:byte
extern _ZN6CStats22m_SprintStaminaCounterE:byte
extern _ZN6CStats23LoadActionReactionStatsEv:near
extern _ZN6CStats24LoadStatUpdateConditionsEv:near
extern _ZN6CStats32PopulateFavoriteRadioStationListEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_b78a04:byte
extern unk_b793d8:byte
extern unk_b793e0:byte
extern unk_b794d4:byte
public _ZN6CStats4InitEv
.text segment byte public use32 'CODE'
_ZN6CStats4InitEv:
push ebx
push edi
xor eax, eax
mov ecx, 052h
mov edi, offset _ZN6CStats14StatTypesFloatE
rep stosd
xor ebx, ebx
mov ecx, 0DFh
mov edi, offset _ZN6CStats12StatTypesIntE
mov byte ptr ds:[unk_b794d4], bl
mov dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], ebx
rep stosd
mov dword ptr ds:[unk_b793e0], 0440E4000h
call near ptr _ZN6CStats20CheckForStatsMessageEb
mov dword ptr ds:[unk_b793d8], 042C80000h
call near ptr _ZN6CStats20CheckForStatsMessageEb
xor eax, eax
mov ecx, 020h
mov edi, offset _ZN6CStats20PedsKilledOfThisTypeE
rep stosd
mov ecx, 064h
mov edi, offset _ZN6CStats21TimesMissionAttemptedE
rep stosd
mov dword ptr ds:[_ZN6CStats21LastMissionPassedNameE], eax
mov dword ptr ds:[unk_b78a04], eax
call near ptr _ZN6CStats32PopulateFavoriteRadioStationListEv
call near ptr _ZN6CStats23LoadActionReactionStatsEv
call near ptr _ZN6CStats24LoadStatUpdateConditionsEv
pop edi
mov dword ptr ds:[_ZN6CStats22m_SprintStaminaCounterE], ebx
mov dword ptr ds:[_ZN6CStats21m_CycleStaminaCounterE], ebx
mov dword ptr ds:[_ZN6CStats20m_SwimStaminaCounterE], ebx
mov dword ptr ds:[_ZN6CStats16m_DrivingCounterE], ebx
mov dword ptr ds:[_ZN6CStats15m_FlyingCounterE], ebx
mov dword ptr ds:[_ZN6CStats13m_BoatCounterE], ebx
mov dword ptr ds:[_ZN6CStats13m_BikeCounterE], ebx
mov dword ptr ds:[_ZN6CStats12m_FatCounterE], ebx
mov dword ptr ds:[_ZN6CStats16m_RunningCounterE], ebx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
