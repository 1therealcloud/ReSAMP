.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock20ms_nGameClockMinutesE:byte
extern _ZN6CClock20ms_nGameClockSecondsE:byte
extern unk_969167:byte
public _ZN6CCheat13MidnightCheatEv
public loc_439538
.text segment byte public use32 'CODE'
_ZN6CCheat13MidnightCheatEv:
mov al, byte ptr ds:[unk_969167]
xor ecx, ecx
db 03Ah,0C1h ; cmp al, cl
sete al
db 03Ah,0C1h ; cmp al, cl
mov byte ptr ds:[unk_969167], al
je short loc_439538
mov byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE], cl
mov byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE], cl
mov word ptr ds:[_ZN6CClock20ms_nGameClockSecondsE], cx
loc_439538:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
