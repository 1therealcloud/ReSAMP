.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock10CurrentDayE:byte
extern _ZN6CClock17ms_nGameClockDaysE:byte
extern _ZN6CClock17ms_nLastClockTickE:byte
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock19ms_nGameClockMonthsE:byte
extern _ZN6CClock20ms_nGameClockMinutesE:byte
extern _ZN6CClock20ms_nGameClockSecondsE:byte
extern _ZN6CClock29ms_nMillisecondsPerGameMinuteE:byte
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_8ccf23:byte
extern unk_96913b:byte
extern unk_969167:byte
extern unk_969168:byte
public _ZN6CClock6UpdateEv
public loc_52cf3b
public loc_52cf71
public loc_52cfba
public loc_52cfc0
public loc_52d001
.text segment byte public use32 'CODE'
_ZN6CClock6UpdateEv:
push esi
mov esi, dword ptr ds:[_ZN6CClock17ms_nLastClockTickE]
push edi
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, edi
sub eax, esi
mov esi, dword ptr ds:[_ZN6CClock29ms_nMillisecondsPerGameMinuteE]
xor cl, cl
cmp eax, esi
mov al, byte ptr ds:[unk_96913b]
jg short loc_52cf3b
db 03Ah,0C1h ; cmp al, cl
je near ptr loc_52d001
loc_52cf3b:
cmp byte ptr ds:[unk_969167], cl
jne near ptr loc_52d001
cmp byte ptr ds:[unk_969168], cl
jne near ptr loc_52d001
inc byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE]
mov edx, dword ptr ds:[_ZN6CClock17ms_nLastClockTickE]
add edx, esi
db 03Ah,0C1h ; cmp al, cl
mov dword ptr ds:[_ZN6CClock17ms_nLastClockTickE], edx
je short loc_52cf71
mov dword ptr ds:[_ZN6CClock17ms_nLastClockTickE], edi
loc_52cf71:
cmp byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE], 03Ch
jb near ptr loc_52d001
mov al, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
inc al
cmp al, 018h
mov byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE], cl
mov byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE], al
jb short loc_52d001
mov al, byte ptr ds:[_ZN6CClock10CurrentDayE]
mov byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE], cl
mov cl, byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE]
inc cl
cmp al, 7
mov byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE], cl
jne short loc_52cfba
mov byte ptr ds:[_ZN6CClock10CurrentDayE], 1
jmp short loc_52cfc0
loc_52cfba:
inc byte ptr ds:[_ZN6CClock10CurrentDayE]
loc_52cfc0:
push 03F800000h
push 086h
call near ptr _ZN6CStats13IncrementStatEtf
mov al, byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE]
mov dl, byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE]
movzx ecx, al
add esp, 8
cmp dl, byte ptr [ecx + unk_8ccf23]
jb short loc_52d001
inc al
cmp al, 0Ch
mov byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE], 1
mov byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE], al
jbe short loc_52d001
mov byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE], 1
loc_52d001:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, dword ptr ds:[_ZN6CClock17ms_nLastClockTickE]
imul eax, eax, 03Ch
xor edx, edx
div dword ptr ds:[_ZN6CClock29ms_nMillisecondsPerGameMinuteE]
pop edi
pop esi
mov word ptr ds:[_ZN6CClock20ms_nGameClockSecondsE], ax
ret
.text ends
end
