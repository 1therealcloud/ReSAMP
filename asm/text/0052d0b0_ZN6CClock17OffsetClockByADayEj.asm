.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock10CurrentDayE:byte
extern _ZN6CClock17ms_nGameClockDaysE:byte
extern _ZN6CClock19ms_nGameClockMonthsE:byte
extern unk_8ccf23:byte
public _ZN6CClock17OffsetClockByADayEj
public loc_52d0f5
public loc_52d10c
public loc_52d123
public loc_52d136
public loc_52d145
.text segment byte public use32 'CODE'
_ZN6CClock17OffsetClockByADayEj:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_52d10c
mov al, byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE]
mov cl, byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE]
push ebx
push esi
movzx esi, al
mov bl, byte ptr [esi + unk_8ccf23]
inc cl
pop esi
db 03Ah,0CBh ; cmp cl, bl
mov byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE], cl
mov dl, 1
pop ebx
jbe short loc_52d0f5
inc al
cmp al, 0Ch
mov byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE], dl
mov byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE], al
jbe short loc_52d0f5
mov byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE], dl
loc_52d0f5:
mov al, byte ptr ds:[_ZN6CClock10CurrentDayE]
inc al
cmp al, 7
mov byte ptr ds:[_ZN6CClock10CurrentDayE], al
jbe short loc_52d145
mov byte ptr ds:[_ZN6CClock10CurrentDayE], dl
ret
loc_52d10c:
dec byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE]
jne short loc_52d136
dec byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE]
jne short loc_52d123
mov byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE], 0Ch
loc_52d123:
movzx eax, byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE]
mov cl, byte ptr [eax + unk_8ccf23]
mov byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE], cl
loc_52d136:
dec byte ptr ds:[_ZN6CClock10CurrentDayE]
jne short loc_52d145
mov byte ptr ds:[_ZN6CClock10CurrentDayE], 7
loc_52d145:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
