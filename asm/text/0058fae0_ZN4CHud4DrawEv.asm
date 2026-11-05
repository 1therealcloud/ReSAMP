.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HelpTripSkipShown:byte
extern TheText:byte
extern _RwEngineInstance:byte
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CGameLogic18SkipCanBeActivatedEv:near
extern _ZN11CMenuSystem16num_menus_in_useE:byte
extern _ZN11CMenuSystem7ProcessEa:near
extern _ZN11CTheScripts11bDisplayHudE:byte
extern _ZN11CTheScripts24bDrawSubtitlesBeforeFadeE:byte
extern _ZN4CHud10DrawWantedEv:near
extern _ZN4CHud12DrawHelpTextEv:near
extern _ZN4CHud12m_BigMessageE:byte
extern _ZN4CHud13DrawSubtitlesEv:near
extern _ZN4CHud14DrawCrossHairsEv:near
extern _ZN4CHud14DrawPlayerInfoEv:near
extern _ZN4CHud14DrawScriptTextEh:near
extern _ZN4CHud14DrawVitalStatsEv:near
extern _ZN4CHud14SetHelpMessageEPcbbb:near
extern _ZN4CHud15DrawVehicleNameEv:near
extern _ZN4CHud17DrawMissionTimersEv:near
extern _ZN4CHud17DrawOddJobMessageEh:near
extern _ZN4CHud18bDrawingVitalStatsE:byte
extern _ZN4CHud23DrawBustedWastedMessageEv:near
extern _ZN4CHud23bScriptDontDisplayRadarE:byte
extern _ZN4CHud24DrawSuccessFailedMessageEv:near
extern _ZN4CHud25m_Wants_To_Draw_3dMarkersE:byte
extern _ZN4CHud29bScriptDontDisplayVehicleNameE:byte
extern _ZN4CHud9DrawRadarEv:near
extern _ZN4CPad20GetDisplayVitalStatsEP4CPed:near
extern _ZN4CPad6GetPadEi:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CRadar13Draw3dMarkersEv:near
extern _ZN6CTimer11m_UserPauseE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN7CReplay4ModeE:byte
extern _ZN7CWeapon13ms_bTakePhotoE:byte
extern aSkip_1:byte
extern drawTripSkipText:near
extern gbCineyCamProcessedOnFrame:byte
extern unk_b6f065:byte
extern unk_ba6769:byte
extern unk_ba677b:byte
public _ZN4CHud4DrawEv
public loc_58fbe0
public loc_58fbee
public loc_58fbf3
public loc_58fc4c
public loc_58fc58
public loc_58fc9f
public loc_58fca6
public loc_58fcbd
public loc_58fce2
public loc_58fcec
public loc_58fcfa
public loc_58fd13
.text segment byte public use32 'CODE'
_ZN4CHud4DrawEv:
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je near ptr loc_58fd13
mov al, byte ptr ds:[_ZN7CWeapon13ms_bTakePhotoE]
test al, al
jne near ptr loc_58fd13
mov al, byte ptr ds:[unk_ba677b]
test al, al
jne near ptr loc_58fd13
mov eax, dword ptr ds:[gbCineyCamProcessedOnFrame]
cmp eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
je near ptr loc_58fd13
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 9
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 3
push 2
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
add esp, 040h
push 0
push 1
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 7
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 5
push 01Dh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 01Eh
call dword ptr [eax + 020h]
mov al, byte ptr ds:[unk_b6f065]
add esp, 020h
test al, al
jne short loc_58fbf3
call near ptr _ZN4CHud14DrawCrossHairsEv
mov al, byte ptr ds:[unk_ba6769]
test al, al
je short loc_58fbe0
mov al, byte ptr ds:[_ZN11CTheScripts11bDisplayHudE]
test al, al
je short loc_58fbe0
call near ptr _ZN4CHud14DrawPlayerInfoEv
call near ptr _ZN4CHud10DrawWantedEv
loc_58fbe0:
mov al, byte ptr ds:[_ZN4CHud29bScriptDontDisplayVehicleNameE]
test al, al
jne short loc_58fbee
call near ptr _ZN4CHud15DrawVehicleNameEv
loc_58fbee:
call near ptr _ZN4CHud17DrawMissionTimersEv
loc_58fbf3:
mov al, byte ptr ds:[_ZN4CHud23bScriptDontDisplayRadarE]
test al, al
jne near ptr loc_58fca6
mov al, byte ptr ds:[unk_b6f065]
test al, al
jne near ptr loc_58fca6
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetDisplayVitalStatsEP4CPed
test ax, ax
je short loc_58fc4c
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
jne short loc_58fc4c
mov byte ptr ds:[_ZN4CHud18bDrawingVitalStatsE], 1
call near ptr _ZN4CHud14DrawVitalStatsEv
jmp short loc_58fc58
loc_58fc4c:
mov byte ptr ds:[_ZN4CHud18bDrawingVitalStatsE], 0
call near ptr _ZN4CHud9DrawRadarEv
loc_58fc58:
call near ptr _ZN10CGameLogic18SkipCanBeActivatedEv
test al, al
je short loc_58fc9f
mov al, byte ptr ds:[_ZN4CHud18bDrawingVitalStatsE]
test al, al
jne short loc_58fc9f
call near ptr drawTripSkipText
mov al, byte ptr ds:[HelpTripSkipShown]
test al, al
jne short loc_58fca6
push 0
push 0
push 1
push offset aSkip_1
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN4CHud14SetHelpMessageEPcbbb
add esp, 010h
mov byte ptr ds:[HelpTripSkipShown], 1
jmp short loc_58fca6
loc_58fc9f:
mov byte ptr ds:[HelpTripSkipShown], 0
loc_58fca6:
cmp byte ptr ds:[_ZN4CHud25m_Wants_To_Draw_3dMarkersE], 1
jne short loc_58fcbd
mov al, byte ptr ds:[unk_b6f065]
test al, al
jne short loc_58fcbd
call near ptr _ZN6CRadar13Draw3dMarkersEv
loc_58fcbd:
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_58fd13
mov al, byte ptr ds:[_ZN4CHud12m_BigMessageE]
test al, al
jne short loc_58fcec
mov al, byte ptr ds:[_ZN11CMenuSystem16num_menus_in_useE]
test al, al
je short loc_58fce2
push -063h
call near ptr _ZN11CMenuSystem7ProcessEa
add esp, 4
loc_58fce2:
push 1
call near ptr _ZN4CHud14DrawScriptTextEh
add esp, 4
loc_58fcec:
mov al, byte ptr ds:[_ZN11CTheScripts24bDrawSubtitlesBeforeFadeE]
test al, al
je short loc_58fcfa
call near ptr _ZN4CHud13DrawSubtitlesEv
loc_58fcfa:
call near ptr _ZN4CHud12DrawHelpTextEv
push 1
call near ptr _ZN4CHud17DrawOddJobMessageEh
add esp, 4
call near ptr _ZN4CHud24DrawSuccessFailedMessageEv
jmp near ptr _ZN4CHud23DrawBustedWastedMessageEv
loc_58fd13:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
