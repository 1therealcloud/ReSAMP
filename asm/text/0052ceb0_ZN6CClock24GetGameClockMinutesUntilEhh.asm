.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock20ms_nGameClockMinutesE:byte
public _ZN6CClock24GetGameClockMinutesUntilEhh
public loc_52cedb
.text segment byte public use32 'CODE'
_ZN6CClock24GetGameClockMinutesUntilEhh:
movzx ecx, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
movzx eax, byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE]
imul ecx, ecx, 03Ch
movzx edx, byte ptr [esp + 8]
add ecx, eax
movzx eax, byte ptr [esp + 4]
imul eax, eax, 03Ch
add eax, edx
cmp eax, ecx
jae short loc_52cedb
add eax, 05A0h
loc_52cedb:
sub eax, ecx
ret
db 090h,090h
.text ends
end
