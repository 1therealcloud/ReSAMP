.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CClock__ms_Stored_nGameClockHours:byte
extern CClock__ms_Stored_nGameClockMinutes:byte
extern _ZN10CPlayerPed39bHasDisplayedPlayerQuitEnterCarHelpTextE:byte
extern _ZN10CTimeCycle13m_ExtraColourE:byte
extern _ZN10CTimeCycle16m_bExtraColourOnE:byte
extern _ZN10CTimeCycle18m_ExtraColourInterE:byte
extern _ZN10CTimeCycle24m_ExtraColourWeatherTypeE:byte
extern _ZN11CWaterLevel21m_nWaterConfigurationE:byte
extern _ZN13CLocalisation10frenchGameE:byte
extern _ZN13CLocalisation10germanGameE:byte
extern _ZN13CLocalisation9nastyGameE:byte
extern _ZN4CPad15bInvertLook4PadE:byte
extern _ZN4CPad6GetPadEi:near
extern _ZN5CGame16bMissionPackGameE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN5CGame9currLevelE:byte
extern _ZN6CCheat19m_bHasPlayerCheatedE:byte
extern _ZN6CClock10CurrentDayE:byte
extern _ZN6CClock17ms_nGameClockDaysE:byte
extern _ZN6CClock17ms_nLastClockTickE:byte
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock19bClockHasBeenStoredE:byte
extern _ZN6CClock19ms_nGameClockMonthsE:byte
extern _ZN6CClock20ms_nGameClockMinutesE:byte
extern _ZN6CClock24ms_Stored_nGameClockDaysE:byte
extern _ZN6CClock26ms_Stored_nGameClockMonthsE:byte
extern _ZN6CClock29ms_nMillisecondsPerGameMinuteE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer13ms_fTimeScaleE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer22ms_fTimeStepNonClippedE:byte
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN7CWanted18MaximumWantedLevelE:byte
extern _ZN7CWanted19nMaximumWantedLevelE:byte
extern _ZN8CWeather14NewWeatherTypeE:byte
extern _ZN8CWeather14OldWeatherTypeE:byte
extern _ZN8CWeather17ForcedWeatherTypeE:byte
extern _ZN8CWeather17WeatherTypeInListE:byte
extern _ZN8CWeather18InterpolationValueE:byte
extern _ZN8CWeather4RainE:byte
extern gbCineyCamMessageDisplayed:byte
extern gbLARiots:byte
extern gbLARiots_NoPoliceCars:byte
extern unk_8a5cc0:byte
extern unk_8a5cc4:byte
extern unk_96918a:byte
extern unk_96918b:byte
extern unk_b6f0dc:byte
extern unk_b6f0f0:byte
extern unk_b6f99c:byte
extern unk_ba6774:byte
public _ZN29CSimpleVariablesSaveStructure7ExtractERj
public loc_5d1fab
public loc_5d211c
public loc_5d212b
public loc_5d2144
public loc_5d2154
.text segment byte public use32 'CODE'
_ZN29CSimpleVariablesSaveStructure7ExtractERj:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx], eax
mov dl, byte ptr [esi + 068h]
mov byte ptr ds:[_ZN5CGame16bMissionPackGameE], dl
mov eax, dword ptr [esi + 06Ch]
mov dword ptr ds:[_ZN5CGame9currLevelE], eax
mov ecx, dword ptr [esi + 078h]
mov edx, dword ptr [esi + 074h]
mov eax, dword ptr [esi + 070h]
push ecx
push edx
push eax
mov ecx, offset unk_b6f99c
call near ptr _ZN7CMatrix12SetTranslateEfff
mov ecx, dword ptr [esi + 07Ch]
mov dword ptr ds:[_ZN6CClock29ms_nMillisecondsPerGameMinuteE], ecx
mov edx, dword ptr [esi + 080h]
mov dword ptr ds:[_ZN6CClock17ms_nLastClockTickE], edx
mov al, byte ptr [esi + 084h]
mov byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE], al
mov cl, byte ptr [esi + 085h]
mov byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE], cl
mov dl, byte ptr [esi + 086h]
mov byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE], dl
mov al, byte ptr [esi + 087h]
mov byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE], al
mov cl, byte ptr [esi + 088h]
mov byte ptr ds:[_ZN6CClock10CurrentDayE], cl
mov dl, byte ptr [esi + 089h]
mov byte ptr ds:[_ZN6CClock26ms_Stored_nGameClockMonthsE], dl
mov al, byte ptr [esi + 08Ah]
mov byte ptr ds:[_ZN6CClock24ms_Stored_nGameClockDaysE], al
mov cl, byte ptr [esi + 08Bh]
mov byte ptr ds:[CClock__ms_Stored_nGameClockHours], cl
mov dl, byte ptr [esi + 08Ch]
mov byte ptr ds:[CClock__ms_Stored_nGameClockMinutes], dl
mov al, byte ptr [esi + 08Dh]
test al, al
setne al
push 0
mov byte ptr ds:[_ZN6CClock19bClockHasBeenStoredE], al
call near ptr _ZN4CPad6GetPadEi
mov cx, word ptr [esi + 08Eh]
mov word ptr [eax + 010Ah], cx
mov dl, byte ptr [esi + 090h]
mov byte ptr ds:[_ZN6CCheat19m_bHasPlayerCheatedE], dl
mov eax, dword ptr [esi + 094h]
mov dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], eax
mov eax, dword ptr [esi + 094h]
add esp, 4
cmp eax, 0F6C36300h
jbe short loc_5d1fab
mov eax, 1
mov dword ptr ds:[_ZN6CClock17ms_nLastClockTickE], eax
mov dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], eax
loc_5d1fab:
mov ecx, dword ptr [esi + 098h]
mov dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE], ecx
mov edx, dword ptr [esi + 09Ch]
mov dword ptr ds:[_ZN6CTimer12ms_fTimeStepE], edx
mov eax, dword ptr [esi + 0A0h]
mov dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE], eax
mov ecx, dword ptr [esi + 0A4h]
mov dword ptr ds:[_ZN6CTimer14m_FrameCounterE], ecx
mov dx, word ptr [esi + 0A8h]
mov word ptr ds:[_ZN8CWeather14OldWeatherTypeE], dx
mov ax, word ptr [esi + 0AAh]
mov word ptr ds:[_ZN8CWeather14NewWeatherTypeE], ax
mov cx, word ptr [esi + 0ACh]
mov word ptr ds:[_ZN8CWeather17ForcedWeatherTypeE], cx
mov edx, dword ptr [esi + 0B0h]
mov dword ptr ds:[_ZN8CWeather18InterpolationValueE], edx
mov eax, dword ptr [esi + 0B4h]
mov dword ptr ds:[_ZN8CWeather17WeatherTypeInListE], eax
mov ecx, dword ptr [esi + 0B8h]
mov dword ptr ds:[_ZN8CWeather4RainE], ecx
mov edx, dword ptr [esi + 0BCh]
mov dword ptr ds:[unk_b6f0dc], edx
mov eax, dword ptr [esi + 0C0h]
mov dword ptr ds:[unk_b6f0f0], eax
mov cl, byte ptr [esi + 011Ch]
mov byte ptr ds:[gbCineyCamMessageDisplayed], cl
mov edx, dword ptr [esi + 0C4h]
mov dword ptr ds:[_ZN5CGame8currAreaE], edx
mov al, byte ptr [esi + 0C8h]
mov byte ptr ds:[_ZN4CPad15bInvertLook4PadE], al
mov ecx, dword ptr [esi + 0CCh]
mov dword ptr ds:[_ZN10CTimeCycle13m_ExtraColourE], ecx
movzx edx, byte ptr [esi + 0D0h]
mov dword ptr ds:[_ZN10CTimeCycle16m_bExtraColourOnE], edx
mov eax, dword ptr [esi + 0D4h]
mov dword ptr ds:[_ZN10CTimeCycle18m_ExtraColourInterE], eax
mov ecx, dword ptr [esi + 0D8h]
mov dword ptr ds:[_ZN10CTimeCycle24m_ExtraColourWeatherTypeE], ecx
mov edx, dword ptr [esi + 0DCh]
mov dword ptr ds:[_ZN11CWaterLevel21m_nWaterConfigurationE], edx
mov al, byte ptr [esi + 0E0h]
mov byte ptr ds:[gbLARiots], al
mov cl, byte ptr [esi + 0E1h]
mov byte ptr ds:[gbLARiots_NoPoliceCars], cl
mov edx, dword ptr [esi + 0E4h]
mov dword ptr ds:[_ZN7CWanted18MaximumWantedLevelE], edx
mov eax, dword ptr [esi + 0E8h]
mov dword ptr ds:[_ZN7CWanted19nMaximumWantedLevelE], eax
mov cl, byte ptr [esi + 0EDh]
mov byte ptr ds:[_ZN13CLocalisation10germanGameE], cl
mov dl, byte ptr [esi + 0ECh]
mov byte ptr ds:[_ZN13CLocalisation10frenchGameE], dl
mov al, byte ptr [esi + 0EEh]
mov byte ptr ds:[_ZN13CLocalisation9nastyGameE], al
mov ecx, dword ptr [esi + 0130h]
mov dword ptr ds:[unk_ba6774], ecx
mov dl, byte ptr [esi + 0134h]
mov byte ptr ds:[_ZN10CPlayerPed39bHasDisplayedPlayerQuitEnterCarHelpTextE], dl
mov al, byte ptr [esi + 0135h]
test al, al
je short loc_5d212b
mov eax, dword ptr ds:[unk_8a5cc4]
test eax, eax
je short loc_5d211c
call eax
jmp short loc_5d212b
loc_5d211c:
mov al, byte ptr ds:[unk_96918b]
test al, al
sete al
mov byte ptr ds:[unk_96918b], al
loc_5d212b:
mov al, byte ptr [esi + 0136h]
test al, al
pop esi
je short loc_5d2154
mov eax, dword ptr ds:[unk_8a5cc0]
test eax, eax
je short loc_5d2144
call eax
ret 4
loc_5d2144:
mov al, byte ptr ds:[unk_96918a]
test al, al
sete cl
mov byte ptr ds:[unk_96918a], cl
loc_5d2154:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
