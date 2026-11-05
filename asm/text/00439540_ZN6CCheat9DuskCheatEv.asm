.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock20ms_nGameClockMinutesE:byte
extern _ZN6CClock20ms_nGameClockSecondsE:byte
extern unk_969168:byte
public _ZN6CCheat9DuskCheatEv
public loc_439569
.text segment byte public use32 'CODE'
_ZN6CCheat9DuskCheatEv:
mov al, byte ptr ds:[unk_969168]
xor ecx, ecx
db 03Ah,0C1h ; cmp al, cl
sete al
db 03Ah,0C1h ; cmp al, cl
mov byte ptr ds:[unk_969168], al
je short loc_439569
mov byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE], 015h
mov byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE], cl
mov word ptr ds:[_ZN6CClock20ms_nGameClockSecondsE], cx
loc_439569:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
