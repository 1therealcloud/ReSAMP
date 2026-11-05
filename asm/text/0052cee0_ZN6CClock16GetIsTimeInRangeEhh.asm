.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock18ms_nGameClockHoursE:byte
public _ZN6CClock16GetIsTimeInRangeEhh
public loc_52cefa
public loc_52cefd
public loc_52cf05
.text segment byte public use32 'CODE'
_ZN6CClock16GetIsTimeInRangeEhh:
mov al, byte ptr [esp + 4]
mov dl, byte ptr [esp + 8]
db 03Ah,0C2h ; cmp al, dl
mov cl, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
ja short loc_52cefd
db 03Ah,0C8h ; cmp cl, al
jb short loc_52cf05
db 03Ah,0CAh ; cmp cl, dl
jae short loc_52cf05
loc_52cefa:
mov al, 1
ret
loc_52cefd:
db 03Ah,0C8h ; cmp cl, al
jae short loc_52cefa
db 03Ah,0CAh ; cmp cl, dl
jb short loc_52cefa
loc_52cf05:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
