.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock10CurrentDayE:byte
extern _ZN6CClock17ms_nGameClockDaysE:byte
extern _ZN6CClock17ms_nLastClockTickE:byte
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock19bClockHasBeenStoredE:byte
extern _ZN6CClock19ms_nGameClockMonthsE:byte
extern _ZN6CClock20ms_nGameClockMinutesE:byte
extern _ZN6CClock20ms_nGameClockSecondsE:byte
extern _ZN6CClock29ms_nMillisecondsPerGameMinuteE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN6CClock10InitialiseEj
.text segment byte public use32 'CODE'
_ZN6CClock10InitialiseEj:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[_ZN6CClock29ms_nMillisecondsPerGameMinuteE], eax
mov al, 1
mov byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE], al
mov byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE], al
xor eax, eax
mov dword ptr ds:[_ZN6CClock17ms_nLastClockTickE], ecx
mov byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE], 0Ch
mov byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE], al
mov word ptr ds:[_ZN6CClock20ms_nGameClockSecondsE], ax
mov byte ptr ds:[_ZN6CClock19bClockHasBeenStoredE], al
mov byte ptr ds:[_ZN6CClock10CurrentDayE], 4
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
