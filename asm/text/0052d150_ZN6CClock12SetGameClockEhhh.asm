.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock10CurrentDayE:byte
extern _ZN6CClock17ms_nGameClockDaysE:byte
extern _ZN6CClock17ms_nLastClockTickE:byte
extern _ZN6CClock18NormaliseGameClockEv:near
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock20ms_nGameClockMinutesE:byte
extern _ZN6CClock20ms_nGameClockSecondsE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN6CClock12SetGameClockEhhh
public loc_52d181
.text segment byte public use32 'CODE'
_ZN6CClock12SetGameClockEhhh:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov cl, byte ptr [esp + 4]
mov dl, byte ptr [esp + 8]
mov dword ptr ds:[_ZN6CClock17ms_nLastClockTickE], eax
mov al, byte ptr [esp + 0Ch]
test al, al
mov byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE], cl
mov byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE], dl
jbe short loc_52d181
mov byte ptr ds:[_ZN6CClock10CurrentDayE], al
inc byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE]
loc_52d181:
mov word ptr ds:[_ZN6CClock20ms_nGameClockSecondsE], 0
jmp near ptr _ZN6CClock18NormaliseGameClockEv
db 090h
.text ends
end
