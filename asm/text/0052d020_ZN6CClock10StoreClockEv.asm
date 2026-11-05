.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CClock__ms_Stored_nGameClockHours:byte
extern CClock__ms_Stored_nGameClockMinutes:byte
extern CClock__ms_Stored_nGameClockSeconds:byte
extern _ZN6CClock17ms_nGameClockDaysE:byte
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock19bClockHasBeenStoredE:byte
extern _ZN6CClock19ms_nGameClockMonthsE:byte
extern _ZN6CClock20ms_nGameClockMinutesE:byte
extern _ZN6CClock20ms_nGameClockSecondsE:byte
extern _ZN6CClock24ms_Stored_nGameClockDaysE:byte
extern _ZN6CClock26ms_Stored_nGameClockMonthsE:byte
public _ZN6CClock10StoreClockEv
.text segment byte public use32 'CODE'
_ZN6CClock10StoreClockEv:
mov al, byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE]
mov cl, byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE]
mov dl, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
mov byte ptr ds:[_ZN6CClock26ms_Stored_nGameClockMonthsE], al
mov al, byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE]
mov byte ptr ds:[_ZN6CClock24ms_Stored_nGameClockDaysE], cl
mov cx, word ptr ds:[_ZN6CClock20ms_nGameClockSecondsE]
mov byte ptr ds:[CClock__ms_Stored_nGameClockHours], dl
mov byte ptr ds:[CClock__ms_Stored_nGameClockMinutes], al
mov word ptr ds:[CClock__ms_Stored_nGameClockSeconds], cx
mov byte ptr ds:[_ZN6CClock19bClockHasBeenStoredE], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
