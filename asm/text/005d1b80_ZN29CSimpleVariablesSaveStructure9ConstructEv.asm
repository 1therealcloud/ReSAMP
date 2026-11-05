.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CClock__ms_Stored_nGameClockHours:byte
extern CClock__ms_Stored_nGameClockMinutes:byte
extern TheText:byte
extern _Z13GxtCharStrlenPKc:near
extern _Z14AsciiToGxtCharPKcPc:near
extern _Z8TextCopyPcPKc:near
extern _ZN10CPlayerPed39bHasDisplayedPlayerQuitEnterCarHelpTextE:byte
extern _ZN10CTimeCycle13m_ExtraColourE:byte
extern _ZN10CTimeCycle16m_bExtraColourOnE:byte
extern _ZN10CTimeCycle18m_ExtraColourInterE:byte
extern _ZN10CTimeCycle24m_ExtraColourWeatherTypeE:byte
extern _ZN11CWaterLevel21m_nWaterConfigurationE:byte
extern _ZN13CLocalisation10frenchGameE:byte
extern _ZN13CLocalisation10germanGameE:byte
extern _ZN13CLocalisation9nastyGameE:byte
extern _ZN19CGenericGameStorage23GetCurrentVersionNumberEv:near
extern _ZN4CPad15bInvertLook4PadE:byte
extern _ZN4CPad6GetPadEi:near
extern _ZN5CGame16bMissionPackGameE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN5CGame9currLevelE:byte
extern _ZN5CText3GetEPKc:near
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
extern _ZN6CStats21LastMissionPassedNameE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer13ms_fTimeScaleE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer22ms_fTimeStepNonClippedE:byte
extern _ZN7CWanted18MaximumWantedLevelE:byte
extern _ZN7CWanted19nMaximumWantedLevelE:byte
extern _ZN8CWeather14NewWeatherTypeE:byte
extern _ZN8CWeather14OldWeatherTypeE:byte
extern _ZN8CWeather17ForcedWeatherTypeE:byte
extern _ZN8CWeather17WeatherTypeInListE:byte
extern _ZN8CWeather18InterpolationValueE:byte
extern _ZN8CWeather4RainE:byte
extern __imp__GetLocalTime@4:byte
extern aItbeg:byte
extern aMpackid:byte
extern a____0:byte
extern gbCineyCamMessageDisplayed:byte
extern gbLARiots:byte
extern gbLARiots_NoPoliceCars:byte
extern unk_86bb18:byte
extern unk_96918a:byte
extern unk_96918b:byte
extern unk_b6f0dc:byte
extern unk_b6f0f0:byte
extern unk_b6f9cc:byte
extern unk_b6f9d0:byte
extern unk_b6f9d4:byte
extern unk_ba6774:byte
public _ZN29CSimpleVariablesSaveStructure9ConstructEv
public loc_5d1b98
public loc_5d1ba8
public loc_5d1bad
public loc_5d1c0e
.text segment byte public use32 'CODE'
_ZN29CSimpleVariablesSaveStructure9ConstructEv:
mov al, byte ptr ds:[_ZN6CStats21LastMissionPassedNameE]
sub esp, 010h
test al, al
push ebp
push esi
push edi
mov esi, ecx
je short loc_5d1b98
push offset _ZN6CStats21LastMissionPassedNameE
jmp short loc_5d1bad
loc_5d1b98:
mov al, byte ptr ds:[_ZN5CGame16bMissionPackGameE]
test al, al
je short loc_5d1ba8
push offset aMpackid
jmp short loc_5d1bad
loc_5d1ba8:
push offset aItbeg
loc_5d1bad:
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
mov cl, byte ptr ds:[unk_86bb18]
mov ebp, eax
mov eax, dword ptr ds:[a____0]
lea edx, [esp + 014h]
mov dword ptr [esp + 0Ch], eax
push edx
lea eax, [esp + 010h]
push eax
mov byte ptr [esp + 018h], cl
call near ptr _Z14AsciiToGxtCharPKcPc
lea edi, [esi + 4]
push ebp
push edi
mov byte ptr [esp + 027h], 0
call near ptr _Z8TextCopyPcPKc
push edi
call near ptr _Z13GxtCharStrlenPKc
add esp, 014h
cmp eax, 016h
mov byte ptr [eax + esi*1 + 4], 0
jle short loc_5d1c0e
lea ecx, [esp + 014h]
push ecx
lea edx, [esi + 016h]
push edx
call near ptr _Z8TextCopyPcPKc
add esp, 8
loc_5d1c0e:
mov byte ptr [esi + 01Bh], 0
call near ptr _ZN19CGenericGameStorage23GetCurrentVersionNumberEv
mov dword ptr [esi], eax
mov al, byte ptr ds:[_ZN5CGame16bMissionPackGameE]
mov byte ptr [esi + 068h], al
mov ecx, dword ptr ds:[_ZN5CGame9currLevelE]
mov dword ptr [esi + 06Ch], ecx
mov eax, dword ptr ds:[unk_b6f9cc]
lea edx, [esi + 070h]
mov dword ptr [edx], eax
mov ecx, dword ptr ds:[unk_b6f9d0]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr ds:[unk_b6f9d4]
mov dword ptr [edx + 8], eax
mov ecx, dword ptr ds:[_ZN6CClock29ms_nMillisecondsPerGameMinuteE]
mov dword ptr [esi + 07Ch], ecx
mov edx, dword ptr ds:[_ZN6CClock17ms_nLastClockTickE]
mov dword ptr [esi + 080h], edx
mov al, byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE]
mov byte ptr [esi + 084h], al
mov cl, byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE]
mov byte ptr [esi + 085h], cl
mov dl, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
mov byte ptr [esi + 086h], dl
mov al, byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE]
mov byte ptr [esi + 087h], al
mov cl, byte ptr ds:[_ZN6CClock10CurrentDayE]
mov byte ptr [esi + 088h], cl
mov dl, byte ptr ds:[_ZN6CClock26ms_Stored_nGameClockMonthsE]
mov byte ptr [esi + 089h], dl
mov al, byte ptr ds:[_ZN6CClock24ms_Stored_nGameClockDaysE]
mov byte ptr [esi + 08Ah], al
mov cl, byte ptr ds:[CClock__ms_Stored_nGameClockHours]
mov byte ptr [esi + 08Bh], cl
mov dl, byte ptr ds:[CClock__ms_Stored_nGameClockMinutes]
mov byte ptr [esi + 08Ch], dl
mov al, byte ptr ds:[_ZN6CClock19bClockHasBeenStoredE]
push 0
mov byte ptr [esi + 08Dh], al
call near ptr _ZN4CPad6GetPadEi
mov cx, word ptr [eax + 010Ah]
mov word ptr [esi + 08Eh], cx
mov cl, byte ptr ds:[_ZN6CCheat19m_bHasPlayerCheatedE]
add esp, 4
test cl, cl
setne dl
mov byte ptr [esi + 090h], dl
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 094h], eax
mov ecx, dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE]
mov dword ptr [esi + 098h], ecx
mov edx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esi + 09Ch], edx
mov eax, dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE]
mov dword ptr [esi + 0A0h], eax
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
mov dword ptr [esi + 0A4h], ecx
mov dx, word ptr ds:[_ZN8CWeather14OldWeatherTypeE]
mov word ptr [esi + 0A8h], dx
mov ax, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
mov word ptr [esi + 0AAh], ax
mov cx, word ptr ds:[_ZN8CWeather17ForcedWeatherTypeE]
mov word ptr [esi + 0ACh], cx
mov edx, dword ptr ds:[_ZN8CWeather18InterpolationValueE]
mov dword ptr [esi + 0B0h], edx
mov eax, dword ptr ds:[_ZN8CWeather17WeatherTypeInListE]
mov dword ptr [esi + 0B4h], eax
mov ecx, dword ptr ds:[_ZN8CWeather4RainE]
mov dword ptr [esi + 0B8h], ecx
mov edx, dword ptr ds:[unk_b6f0dc]
mov dword ptr [esi + 0BCh], edx
mov eax, dword ptr ds:[unk_b6f0f0]
mov dword ptr [esi + 0C0h], eax
mov cl, byte ptr ds:[gbCineyCamMessageDisplayed]
mov byte ptr [esi + 011Ch], cl
mov edx, dword ptr ds:[_ZN5CGame8currAreaE]
mov dword ptr [esi + 0C4h], edx
mov al, byte ptr ds:[_ZN4CPad15bInvertLook4PadE]
test al, al
setne al
mov byte ptr [esi + 0C8h], al
mov ecx, dword ptr ds:[_ZN10CTimeCycle13m_ExtraColourE]
mov dword ptr [esi + 0CCh], ecx
mov edi, dword ptr ds:[_ZN10CTimeCycle16m_bExtraColourOnE]
test edi, edi
setne dl
mov byte ptr [esi + 0D0h], dl
mov eax, dword ptr ds:[_ZN10CTimeCycle18m_ExtraColourInterE]
mov dword ptr [esi + 0D4h], eax
mov ecx, dword ptr ds:[_ZN10CTimeCycle24m_ExtraColourWeatherTypeE]
mov dword ptr [esi + 0D8h], ecx
mov edx, dword ptr ds:[_ZN11CWaterLevel21m_nWaterConfigurationE]
mov dword ptr [esi + 0DCh], edx
mov al, byte ptr ds:[gbLARiots]
mov byte ptr [esi + 0E0h], al
mov cl, byte ptr ds:[gbLARiots_NoPoliceCars]
mov byte ptr [esi + 0E1h], cl
mov edx, dword ptr ds:[_ZN7CWanted18MaximumWantedLevelE]
mov dword ptr [esi + 0E4h], edx
mov eax, dword ptr ds:[_ZN7CWanted19nMaximumWantedLevelE]
mov dword ptr [esi + 0E8h], eax
mov cl, byte ptr ds:[_ZN13CLocalisation10germanGameE]
mov byte ptr [esi + 0EDh], cl
mov dl, byte ptr ds:[_ZN13CLocalisation10frenchGameE]
mov byte ptr [esi + 0ECh], dl
mov al, byte ptr ds:[_ZN13CLocalisation9nastyGameE]
lea ecx, [esi + 011Eh]
push ecx
mov byte ptr [esi + 0EEh], al
call dword ptr ds:[__imp__GetLocalTime@4]
mov edx, dword ptr ds:[unk_ba6774]
mov dword ptr [esi + 0130h], edx
mov al, byte ptr ds:[_ZN10CPlayerPed39bHasDisplayedPlayerQuitEnterCarHelpTextE]
mov byte ptr [esi + 0134h], al
mov cl, byte ptr ds:[unk_96918b]
test cl, cl
setne cl
mov byte ptr [esi + 0135h], cl
mov al, byte ptr ds:[unk_96918a]
test al, al
setne dl
pop edi
mov byte ptr [esi + 0136h], dl
pop esi
pop ebp
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
