.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock17ms_nGameClockDaysE:byte
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock19ms_nGameClockMonthsE:byte
extern _ZN6CClock20ms_nGameClockMinutesE:byte
extern _ZN6CClock20ms_nGameClockSecondsE:byte
public _ZN6CClock18NormaliseGameClockEv
public loc_52ce10
public loc_52ce1f
public loc_52ce42
public loc_52ce50
public loc_52ce56
public loc_52ce72
public loc_52ce7e
public loc_52ce94
public loc_52cea2
.text segment byte public use32 'CODE'
_ZN6CClock18NormaliseGameClockEv:
mov cx, word ptr ds:[_ZN6CClock20ms_nGameClockSecondsE]
cmp cx, 03Ch
push ebx
mov bl, byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE]
jb short loc_52ce1f
movzx edx, cx
mov eax, 088888889h
mul edx
shr edx, 5
movzx eax, dx
add bl, al
mov byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE], bl
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_52ce10:
db 066h,081h,0C1h,0C4h,0FFh ; add cx, 0xffc4
dec eax
jne short loc_52ce10
mov word ptr ds:[_ZN6CClock20ms_nGameClockSecondsE], cx
loc_52ce1f:
cmp bl, 03Ch
jb short loc_52ce50
movzx ecx, bl
mov eax, 088888889h
mul ecx
mov cl, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
shr edx, 5
movzx eax, dl
add cl, al
mov byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE], cl
loc_52ce42:
add bl, 0C4h
dec eax
jne short loc_52ce42
mov byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE], bl
jmp short loc_52ce56
loc_52ce50:
mov cl, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
loc_52ce56:
cmp cl, 018h
pop ebx
jb short loc_52ce7e
movzx edx, cl
mov eax, 0AAAAAAABh
mul edx
shr edx, 4
movzx eax, dl
add byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE], al
loc_52ce72:
add cl, 0E8h
dec eax
jne short loc_52ce72
mov byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE], cl
loc_52ce7e:
cmp byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE], 01Fh
mov al, 1
jbe short loc_52ce94
inc byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE]
mov byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE], al
loc_52ce94:
cmp byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE], 0Ch
jbe short loc_52cea2
mov byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE], al
loc_52cea2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
