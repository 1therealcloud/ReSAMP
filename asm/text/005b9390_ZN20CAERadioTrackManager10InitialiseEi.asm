.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN20CAERadioTrackManager18m_nStatsPassedCat1E:byte
extern _ZN20CAERadioTrackManager19m_nStatsPassedRiot1E:byte
extern _ZN20CAERadioTrackManager19m_nStatsStartedCat2E:byte
extern _ZN20CAERadioTrackManager20m_nIdentIndexHistoryE:byte
extern _ZN20CAERadioTrackManager20m_nStatsCitiesPassedE:byte
extern _ZN20CAERadioTrackManager20m_nStatsPassedLAFin2E:byte
extern _ZN20CAERadioTrackManager20m_nStatsPassedRyder2E:byte
extern _ZN20CAERadioTrackManager20m_nStatsPassedStrap4E:byte
extern _ZN20CAERadioTrackManager20m_nStatsPassedSweet2E:byte
extern _ZN20CAERadioTrackManager20m_nStatsPassedTruth2E:byte
extern _ZN20CAERadioTrackManager21m_nAdvertIndexHistoryE:byte
extern _ZN20CAERadioTrackManager21m_nStatsPassedCasino3E:byte
extern _ZN20CAERadioTrackManager21m_nStatsPassedCasino6E:byte
extern _ZN20CAERadioTrackManager21m_nStatsPassedDesert1E:byte
extern _ZN20CAERadioTrackManager21m_nStatsPassedDesert3E:byte
extern _ZN20CAERadioTrackManager21m_nStatsPassedDesert5E:byte
extern _ZN20CAERadioTrackManager21m_nStatsPassedDesert8E:byte
extern _ZN20CAERadioTrackManager21m_nStatsPassedFarlie3E:byte
extern _ZN20CAERadioTrackManager21m_nStatsPassedSCrash1E:byte
extern _ZN20CAERadioTrackManager21m_nStatsPassedVCrash2E:byte
extern _ZN20CAERadioTrackManager21m_nStatsStartedCrash1E:byte
extern _ZN20CAERadioTrackManager22m_nStatsPassedCasino10E:byte
extern _ZN20CAERadioTrackManager22m_nStatsPassedDesert10E:byte
extern _ZN20CAERadioTrackManager22m_nStatsPassedMansion2E:byte
extern _ZN20CAERadioTrackManager23m_nDJBanterIndexHistoryE:byte
extern _ZN20CAERadioTrackManager23m_nSpecialDJBanterIndexE:byte
extern _ZN20CAERadioTrackManager23m_nStatsStartedBadlandsE:byte
extern _ZN20CAERadioTrackManager25m_nMusicTrackIndexHistoryE:byte
extern _ZN20CAERadioTrackManager25m_nSpecialDJBanterPendingE:byte
extern _ZN20CAERadioTrackManager27m_nStatsLastHitTimeOutHoursE:byte
extern _ZN20CAERadioTrackManager28m_nStatsLastHitGameClockDaysE:byte
extern _ZN20CAERadioTrackManager29m_nStatsLastHitGameClockHoursE:byte
extern _ZN6CStats31GetFullFavoriteRadioStationListEv:near
extern _getUserTracksMode:near
extern userTracksStuff:byte
public _ZN20CAERadioTrackManager10InitialiseEi
public loc_5b93f0
public loc_5b9445
public loc_5b94c5
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager10InitialiseEi:
sub esp, 0Ch
mov eax, dword ptr [esp + 010h]
push ebx
push ebp
mov ebp, ecx
xor ebx, ebx
push esi
push edi
mov dword ptr [ebp + 064h], eax
mov dword ptr [ebp + 068h], 7
mov byte ptr [ebp], bl
mov byte ptr [ebp + 1], bl
call near ptr _ZN6CStats31GetFullFavoriteRadioStationListEv
lea edi, [ebp + 018h]
mov ecx, 0Eh
mov esi, eax
rep movsd
lea ecx, [ebp + 8]
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 014h], offset _ZN20CAERadioTrackManager23m_nDJBanterIndexHistoryE
mov dword ptr [esp + 010h], offset _ZN20CAERadioTrackManager21m_nAdvertIndexHistoryE
mov dword ptr [esp + 020h], offset _ZN20CAERadioTrackManager20m_nIdentIndexHistoryE
mov esi, offset _ZN20CAERadioTrackManager25m_nMusicTrackIndexHistoryE
lea edx, [ebp + 0110h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5b93f0:
mov edi, dword ptr [esp + 020h]
or eax, 0FFFFFFFFh
mov ecx, esi
mov dword ptr [ecx], eax
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 0Ch], eax
mov dword ptr [ecx + 010h], eax
or eax, 0FFFFFFFFh
mov ecx, 8
rep stosd
mov edi, dword ptr [esp + 010h]
or eax, 0FFFFFFFFh
mov ecx, 028h
rep stosd
mov edi, dword ptr [esp + 014h]
or eax, 0FFFFFFFFh
mov ecx, 0Fh
rep stosd
or edi, 0FFFFFFFFh
mov dword ptr [edx - 4], edi
mov dword ptr [edx], edi
mov byte ptr [edx + 017h], 0FFh
mov byte ptr [edx + 018h], 0FFh
mov dword ptr [edx + 4], edi
xor eax, eax
lea ecx, [edx + 8]
loc_5b9445:
mov dword ptr [ecx - 018h], ebx
mov dword ptr [ecx], edi
mov byte ptr [edx + eax*1 + 014h], 6
inc eax
add ecx, 4
cmp eax, 3
jl short loc_5b9445
mov ecx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 018h]
add ecx, 020h
mov dword ptr [esp + 020h], ecx
add dword ptr [esp + 010h], 0A0h
mov ecx, dword ptr [esp + 014h]
add ecx, 03Ch
add esi, 014h
add edx, 02Ch
mov byte ptr [eax], bl
inc eax
cmp esi, offset _ZN20CAERadioTrackManager27m_nStatsLastHitTimeOutHoursE
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], eax
jl near ptr loc_5b93f0
push 0Dh
push 1
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
lea esi, [ebp + 088h]
mov byte ptr [ebp + 0ADh], al
add esp, 8
mov byte ptr [ebp + 0AEh], bl
mov byte ptr [ebp + 0ACh], 2
lea eax, [ebp + 0B4h]
mov ecx, esi
mov edx, 5
loc_5b94c5:
mov byte ptr [eax + 7], 0FFh
mov dword ptr [ecx], edi
add ecx, 4
mov byte ptr [eax], 6
inc eax
dec edx
jne short loc_5b94c5
mov dword ptr [ebp + 09Ch], edi
mov dword ptr [ebp + 0A0h], edi
mov byte ptr [ebp + 0B9h], 6
mov byte ptr [ebp + 0C0h], 0FFh
mov byte ptr [ebp + 0BAh], 6
mov byte ptr [ebp + 0C1h], 0FFh
mov dword ptr [ebp + 0A4h], ebx
mov dword ptr [ebp + 0A8h], ebx
mov dword ptr [ebp + 06Ch], ebx
mov dword ptr [ebp + 070h], ebx
mov dword ptr [ebp + 050h], ebx
mov dword ptr [ebp + 054h], ebx
mov dword ptr [ebp + 058h], ebx
mov byte ptr [ebp + 016h], 0FFh
mov byte ptr [ebp + 017h], 0FFh
mov byte ptr [ebp + 2], bl
mov dword ptr [ebp + 060h], ebx
mov dword ptr [ebp + 05Ch], ebx
mov byte ptr [ebp + 3], bl
mov byte ptr [ebp + 7], 1
mov byte ptr [ebp + 4], 1
or eax, 0FFFFFFFFh
mov dword ptr [ebp + 074h], eax
mov dword ptr [ebp + 078h], eax
mov dword ptr [ebp + 07Ch], eax
lea edi, [ebp + 0C4h]
mov ecx, 0Fh
rep movsd
mov byte ptr ds:[_ZN20CAERadioTrackManager25m_nSpecialDJBanterPendingE], 3
mov byte ptr ds:[_ZN20CAERadioTrackManager23m_nSpecialDJBanterIndexE], 0FFh
mov byte ptr [ebp + 5], bl
mov byte ptr [ebp + 6], bl
mov dword ptr [ebp + 080h], ebx
mov dword ptr [ebp + 084h], ebx
mov byte ptr ds:[_ZN20CAERadioTrackManager20m_nStatsCitiesPassedE], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager28m_nStatsLastHitGameClockDaysE], 0FFh
mov byte ptr ds:[_ZN20CAERadioTrackManager29m_nStatsLastHitGameClockHoursE], 0FFh
mov byte ptr ds:[_ZN20CAERadioTrackManager27m_nStatsLastHitTimeOutHoursE], 0FFh
mov byte ptr ds:[_ZN20CAERadioTrackManager21m_nStatsPassedCasino3E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager21m_nStatsPassedCasino6E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager22m_nStatsPassedCasino10E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager18m_nStatsPassedCat1E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager21m_nStatsPassedDesert1E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager21m_nStatsPassedDesert3E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager21m_nStatsPassedDesert5E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager21m_nStatsPassedDesert8E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager22m_nStatsPassedDesert10E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager21m_nStatsPassedFarlie3E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager20m_nStatsPassedLAFin2E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager22m_nStatsPassedMansion2E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager20m_nStatsPassedRyder2E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager19m_nStatsPassedRiot1E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager21m_nStatsPassedSCrash1E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager20m_nStatsPassedStrap4E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager20m_nStatsPassedSweet2E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager20m_nStatsPassedTruth2E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager21m_nStatsPassedVCrash2E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager23m_nStatsStartedBadlandsE], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager19m_nStatsStartedCat2E], bl
mov byte ptr ds:[_ZN20CAERadioTrackManager21m_nStatsStartedCrash1E], bl
mov ecx, offset userTracksStuff
mov dword ptr [ebp + 0368h], ebx
call near ptr _getUserTracksMode
pop edi
pop esi
mov byte ptr [ebp + 036Ch], al
pop ebp
mov al, 1
pop ebx
add esp, 0Ch
ret 4
db 090h,090h
.text ends
end
